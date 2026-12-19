// Z4 comparison only: production obligation collection, independent of types.rs.
// Adapted from comparison/direct.rs. No reference semantics or proof fallback.
use mizar_frontend::{
    lexical_env::{FrontendLexicalEnvironmentError, LexicalEnvironmentRequest,
        LexicalSummaryProvider, ResolvedImports},
    orchestration::Frontend, parsing::MizarParserSeam,
    source::{FrontendSourceLoader, SourceUnitLoader, SourceUnitRequest},
};
use mizar_resolve::{declarations::DeclarationShellCollector, env::NamespacePath,
    resolved_ast::SurfaceResolvedArena, symbols::SignatureProjectionExtractor};
use mizar_session::{BuildSnapshotId, DiskSourceLoader, Edition,
    InMemorySessionIdAllocator, ModulePath, PackageId, SourceInput, SourceOriginInput,
    normalize_path};

struct NoImports;
impl LexicalSummaryProvider for NoImports {
    fn resolve_imports(&self, r: &LexicalEnvironmentRequest<'_>)
        -> Result<ResolvedImports, FrontendLexicalEnvironmentError> {
        assert!(r.import_stubs.is_empty());
        Ok(ResolvedImports { imports: vec![], summaries: vec![], diagnostics: vec![] })
    }
}

fn main() -> Result<(), String> {
    let root = std::env::current_dir().unwrap();
    let file = std::env::args().nth(1).expect("file");
    let module = file.strip_suffix(".miz").unwrap();
    let path = root.join("src").join(&file);
    let text = std::fs::read_to_string(&path).unwrap();
    let loader = FrontendSourceLoader::new(DiskSourceLoader::new(&root));
    let request = SourceUnitRequest {
        snapshot: BuildSnapshotId::from_published_schema_str(&format!(
            "mizar-session-build-snapshot-v1:{:064x}", 3)).unwrap(),
        input: SourceInput {
            package_id: PackageId::new("lib01-probes"),
            module_path: ModulePath::new(module),
            normalized_path: normalize_path(&root, &path).unwrap(),
            edition: Edition::new("2026"), origin: SourceOriginInput::Disk { path },
        },
    };
    let unit = loader.load_source_unit(request, &InMemorySessionIdAllocator::new()).unwrap();
    let (output, witness) = Frontend::new(loader, NoImports, MizarParserSeam)
        .run_loaded_with_comment_metadata(unit, &text).unwrap();
    let ast = output.ast.as_ref().ok_or("missing AST")?;
    if !output.diagnostics.is_empty() || ast.nodes().iter().any(|n| n.recovered) {
        return Err("unclean syntax".into());
    }
    let source = SurfaceResolvedArena::lower_edition_bound_frontend(
        &output, Some(&output.source), witness.as_ref())?;
    let shells = DeclarationShellCollector::new(ast, source.module()).collect();
    let symbols = SignatureProjectionExtractor::new(ast, &shells, NamespacePath::new(module))
        .collect(source.module());
    if !symbols.diagnostics().is_empty() { return Err("declarations".into()); }
    let sequence = mizar_checker::source_sequent::check_source_definitions(&source, symbols.env())?;
    println!("collected obligations {}", sequence.items().len());
    Ok(())
}
