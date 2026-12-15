// #60 local processor capability only. Same direct lexical summaries as the
// syntax probe. No dependency resolution, Tracer input or semantic fallback.
use mizar_checker::{
    type_checker::check_source_algorithm_types,
    typed_ast::{TypedArena, TypedNode, TypedNodeId},
};
use mizar_frontend::{
    orchestration::Frontend,
    parsing::MizarParserSeam,
    source::{FrontendSourceLoader, SourceUnitRequest},
};
use mizar_resolve::{
    declarations::DeclarationShellCollector,
    env::NamespacePath,
    resolved_ast::{ModuleId, SurfaceResolvedArena},
    symbols::SignatureProjectionExtractor,
};
use mizar_session::{
    BuildSnapshotId, DiskSourceLoader, Edition, InMemorySessionIdAllocator, ModulePath, PackageId,
    SourceInput, SourceOriginInput, normalize_path,
};

mod syntax {
    #![allow(dead_code)]
    include!("../../capabilities/parse.rs");

    pub(super) fn imports(
        root: std::path::PathBuf,
        current: String,
    ) -> impl LexicalSummaryProvider {
        LexicalImports { root, current }
    }
}

fn main() -> Result<(), String> {
    let root = std::env::current_dir().unwrap();
    let file = std::env::args().nth(1).expect("path below src");
    let path = root.join("src").join(&file);
    let module = file.strip_suffix(".miz").unwrap().replace('/', ".");
    let package_id = PackageId::new("lib01-probes");
    let module_path = ModulePath::new(&module);
    let id = ModuleId::new(package_id.clone(), module_path.clone());
    let output = Frontend::new(
        FrontendSourceLoader::new(DiskSourceLoader::new(&root)),
        syntax::imports(root.clone(), module),
        MizarParserSeam,
    )
    .run(
        SourceUnitRequest {
            snapshot: BuildSnapshotId::from_published_schema_str(&format!(
                "mizar-session-build-snapshot-v1:{:064x}",
                3
            ))
            .unwrap(),
            input: SourceInput {
                package_id,
                module_path,
                normalized_path: normalize_path(&root, &path).unwrap(),
                edition: Edition::new("2026"),
                origin: SourceOriginInput::Disk { path },
            },
        },
        &InMemorySessionIdAllocator::new(),
    )
    .unwrap();
    let ast = output.ast.ok_or("missing AST")?;
    if !output.diagnostics.is_empty() || ast.nodes().iter().any(|n| n.recovered) {
        return Err("unclean syntax".into());
    }
    let shells = DeclarationShellCollector::new(&ast, &id).collect();
    let symbols =
        SignatureProjectionExtractor::new(&ast, &shells, NamespacePath::new(id.path().as_str()))
            .collect(&id);
    for diagnostic in symbols.diagnostics() {
        eprintln!(
            "{:?} {} {:?}",
            diagnostic.class(),
            diagnostic.spelling(),
            diagnostic.range()
        );
    }
    if !symbols.diagnostics().is_empty() {
        return Err("declarations".into());
    }
    let algorithms = symbols
        .env()
        .symbols()
        .iter()
        .filter(|entry| entry.kind() == mizar_resolve::env::SymbolKind::Algorithm)
        .map(|entry| entry.primary_spelling())
        .collect::<Vec<_>>();
    println!("collected Algorithms: {algorithms:?}");
    if algorithms.is_empty() {
        return Ok(());
    }
    let source = SurfaceResolvedArena::lower(&ast, &id).map_err(|e| format!("surface: {e}"))?;
    // The checker requires an index-preserving view, with no inferred types supplied.
    let tree = source.arena();
    let nodes = tree
        .iter()
        .map(|(i, n)| {
            let children = n
                .children()
                .iter()
                .map(|c| TypedNodeId::new(c.index()))
                .collect();
            TypedNode::new(format!("{:?}", n.kind()), n.origin().anchor().clone())
                .with_children(children)
                .with_resolved_node(i)
        })
        .collect();
    let view = TypedArena::try_new(Some(TypedNodeId::new(tree.root().index())), nodes).unwrap();
    let checked = check_source_algorithm_types(&source, &view, symbols.env())
        .map_err(|e| format!("types: {e}"))?;
    println!("checked {:?}", checked.algorithm().0);
    let core = mizar_core::elaborator::lower_source_algorithms(&checked)
        .map_err(|e| format!("lower: {e}"))?;
    println!(
        "core diagnostics={} seeds={}",
        core.diagnostics().len(),
        core.obligation_seeds().len()
    );
    Ok(())
}
