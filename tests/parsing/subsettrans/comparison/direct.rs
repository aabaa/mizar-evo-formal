// #60 comparison only. Follow processor #121 foundation_pin/m_seq.rs's
// local intake for import-free inputs. Do not build a public interface.
use mizar_frontend::{
    lexical_env::{
        FrontendLexicalEnvironmentError, LexicalEnvironmentRequest, LexicalSummaryProvider,
        ResolvedImports,
    },
    orchestration::Frontend,
    parsing::MizarParserSeam,
    source::{FrontendSourceLoader, SourceUnitLoader, SourceUnitRequest},
};
use mizar_resolve::{
    declarations::DeclarationShellCollector, env::NamespacePath,
    resolved_ast::SurfaceResolvedArena, symbols::SignatureProjectionExtractor,
};
use mizar_session::{
    BuildSnapshotId, DiskSourceLoader, Edition, InMemorySessionIdAllocator, ModulePath, PackageId,
    SourceInput, SourceOriginInput, normalize_path,
};

struct NoImports;
impl LexicalSummaryProvider for NoImports {
    fn resolve_imports(
        &self,
        request: &LexicalEnvironmentRequest<'_>,
    ) -> Result<ResolvedImports, FrontendLexicalEnvironmentError> {
        assert!(request.import_stubs.is_empty());
        Ok(ResolvedImports {
            imports: vec![],
            summaries: vec![],
            diagnostics: vec![],
        })
    }
}

fn main() -> Result<(), String> {
    let root = std::env::current_dir().unwrap();
    let path = root.join("src/sample.miz");
    let text = std::fs::read_to_string(&path).unwrap();
    let loader = FrontendSourceLoader::new(DiskSourceLoader::new(&root));
    let request = SourceUnitRequest {
        snapshot: BuildSnapshotId::from_published_schema_str(&format!(
            "mizar-session-build-snapshot-v1:{:064x}",
            3
        ))
        .unwrap(),
        input: SourceInput {
            package_id: PackageId::new("formal"),
            module_path: ModulePath::new("sample"),
            normalized_path: normalize_path(&root, &path).unwrap(),
            edition: Edition::new("2026"),
            origin: SourceOriginInput::Disk { path },
        },
    };
    let unit = loader
        .load_source_unit(request, &InMemorySessionIdAllocator::new())
        .unwrap();
    let (output, witness) = Frontend::new(loader, NoImports, MizarParserSeam)
        .run_loaded_with_comment_metadata(unit, &text)
        .unwrap();
    let source = SurfaceResolvedArena::lower_edition_bound_frontend(
        &output,
        Some(&output.source),
        witness.as_ref(),
    )?;
    let ast = output.ast.as_ref().ok_or("missing AST")?;
    let shells = DeclarationShellCollector::new(ast, source.module()).collect();
    let symbols = SignatureProjectionExtractor::new(ast, &shells, NamespacePath::new("sample"))
        .collect(source.module());
    if !symbols.diagnostics().is_empty() {
        return Err("declarations".into());
    }
    let sequence = mizar_checker::source_sequent::check_source_definitions(&source, symbols.env())?;
    println!("collected {}", sequence.items().len());
    let policy = mizar_proof::policy::VerifierPolicy::development();
    let result = mizar_proof::status::check_source_definitions(&source, symbols.env(), &policy)?;
    println!("checked {}", result.len());
    for s in result {
        println!("{}", s.local().as_str());
    }
    Ok(())
}
