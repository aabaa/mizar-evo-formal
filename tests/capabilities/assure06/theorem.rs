// ASSURE-06 capability launcher, not a proof implementation. Calls only the
// pinned processor's original-source theorem path (frontend_adapter/vc.rs).
use mizar_frontend::{
    orchestration::Frontend, parsing::MizarParserSeam,
    source::{FrontendSourceLoader, SourceUnitRequest},
};
use mizar_session::{
    BuildSnapshotId, DiskSourceLoader, Edition, InMemorySessionIdAllocator,
    ModulePath, PackageId, SourceInput, SourceOriginInput, normalize_path,
};

mod syntax {
    #![allow(dead_code)]
    include!("../parse.rs");
    pub(super) fn imports(root: std::path::PathBuf, current: String)
        -> impl LexicalSummaryProvider {
        LexicalImports { root, current }
    }
}

fn main() -> Result<(), String> {
    let root = std::env::current_dir().map_err(|e| e.to_string())?;
    let file = std::env::args().nth(1).ok_or("expected file below src")?;
    let path = root.join("src").join(&file);
    let module = file.strip_suffix(".miz").ok_or("expected .miz")?.replace('/', ".");
    let snapshot = BuildSnapshotId::from_published_schema_str(&format!(
        "mizar-session-build-snapshot-v1:{:064x}", 3,
    )).map_err(|e| e.to_string())?;
    let package = PackageId::new("assure06-probes");
    let module_path = ModulePath::new(&module);
    let resolver_module = mizar_resolve::resolved_ast::ModuleId::new(
        package.clone(), module_path.clone(),
    );
    let output = Frontend::new(
        FrontendSourceLoader::new(DiskSourceLoader::new(&root)),
        syntax::imports(root.clone(), module), MizarParserSeam,
    ).run(SourceUnitRequest {
        snapshot,
        input: SourceInput {
            package_id: package, module_path,
            normalized_path: normalize_path(&root, &path).map_err(|e| e.to_string())?,
            edition: Edition::new("2026"), origin: SourceOriginInput::Disk { path },
        },
    }, &InMemorySessionIdAllocator::new()).map_err(|e| e.to_string())?;
    let ast = output.ast.as_ref().ok_or("missing AST")?;
    if !output.diagnostics.is_empty() || ast.nodes().iter().any(|n| n.recovered) {
        return Err("unclean syntax; proof checking not reached".into());
    }
    println!("stage=syntax clean");
    let (source, symbols) = mizar_resolve::symbols::source_theorem_module_original_inputs(
        ast, &resolver_module,
    )?.ok_or("original-source theorem profile unavailable")?;
    println!("stage=original-source inputs");
    mizar_resolve::symbols::source_theorem_module_candidates(ast, &source, &symbols)?
        .ok_or("original-source theorem candidates unavailable")?;
    let scope = mizar_resolve::names::SourceVariableScopeResolver::resolve_proof_occurrences(
        mizar_resolve::names::SourceVariableScopeInput::new(ast, &resolver_module, &symbols),
    ).map_err(|e| format!("{e:?}"))?;
    let metadata = mizar_checker::type_checker::check_source_theorem_metadata(
        &source, &symbols, &scope,
    )?;
    let (scope, labels, resolved) = mizar_resolve::symbols::source_proof_inputs(&source, &symbols)?;
    let check = mizar_checker::type_checker::SourceVariableSemanticsChecker::check_theorem_skeletons(
        &source, &metadata.2, &scope, &symbols, &labels, &resolved, None,
    )?;
    println!("stage=typed theorem");
    let core = mizar_core::elaborator::lower_source_theorem_skeletons(&check, None)?;
    let vcs = mizar_vc::generator::generate_source_theorem_vcs(
        &core, snapshot,
        &mizar_vc::vc_ir::GenerationSchemaVersion::new("source-theorem-local-v1"),
        &mizar_vc::vc_ir::VcSchemaVersion::new("vc-v1"),
    )?;
    // No zero-case success, and no promotion of a projected or requested status.
    if vcs.vcs().is_empty() { return Err("no theorem VCs; no proof credit".into()); }
    println!("stage=VC count={}", vcs.vcs().len());
    let policy = mizar_proof::policy::VerifierPolicy::release();
    for vc in vcs.vcs() {
        let (_, _, result, decision, _, _) =
            mizar_proof::status::check_source_theorem_reflexivity_with_status(
                &source, &check, &symbols, snapshot, vc.id, &policy,
            )?;
        println!("kernel={:?} policy={:?}", result.status(), decision.class);
        if result.status() != mizar_kernel::checker::KernelCheckStatus::Accepted {
            return Err("Kernel refused theorem".into());
        }
    }
    Ok(())
}
