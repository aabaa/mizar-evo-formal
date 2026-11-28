// LIB-01 syntax-only probe launcher. No AST mapping or semantic implementation.
// Build externally with the three pinned path dependencies in README.md.
use mizar_frontend::{
    lexical_env::*,
    orchestration::Frontend,
    parsing::MizarParserSeam,
    source::{FrontendSourceLoader, SourceUnitRequest},
};
use mizar_session::{
    BuildSnapshotId, DiskSourceLoader, Edition, InMemorySessionIdAllocator, ModulePath, PackageId,
    SourceInput, SourceOriginInput, normalize_path,
};

// Fixture-only lexical inputs, collected by the pinned upstream lexer from
// direct imports. All imported declarations here are public, with no exports
// or operator declarations. This grants no semantic dependency checking.
struct LexicalImports {
    root: std::path::PathBuf,
    current: String,
}
impl LexicalSummaryProvider for LexicalImports {
    fn resolve_imports(
        &self,
        request: &LexicalEnvironmentRequest<'_>,
    ) -> Result<ResolvedImports, FrontendLexicalEnvironmentError> {
        let mut imports = Vec::new();
        let mut summaries = Vec::new();
        for (ordinal, stub) in request.import_stubs.iter().enumerate() {
            let module_id = ModuleId::new(stub.path.spelling.as_ref());
            imports.push(ResolvedImportEntry {
                stub_ordinal: ordinal,
                stub_span: stub.span,
                import: ResolvedImport {
                    module_id: module_id.clone(),
                },
            });
            let spelling = stub.path.spelling.as_ref();
            let mut parts: Vec<&str> = self.current.split('.').collect();
            parts.pop();
            let module = if let Some(rest) = spelling.strip_prefix("..") {
                parts.pop();
                format!("{}.{}", parts.join("."), rest)
            } else if let Some(rest) = spelling.strip_prefix('.') {
                format!("{}.{}", parts.join("."), rest)
            } else {
                spelling.to_owned()
            };
            let text = std::fs::read_to_string(
                self.root
                    .join("src")
                    .join(module.replace('.', "/") + ".miz"),
            )
            .unwrap();
            let preprocessed = mizar_lexer::preprocess_source_for_lexing(&text);
            assert!(preprocessed.diagnostics.is_empty());
            let raw = mizar_lexer::scan_raw(&preprocessed.lexical_text).unwrap();
            let local = mizar_lexer::collect_local_lexical_declarations(&raw, module_id.clone());
            let shapes = local
                .user_symbols
                .into_iter()
                .map(|s| ExportedSymbolShape {
                    spelling: s.spelling,
                    symbol_id: s.symbol_id,
                    source_module: s.source_module,
                    export_rank: s.export_rank,
                    kind: s.kind,
                    arity: s.arity,
                    operator: s.operator,
                })
                .collect();
            summaries.push(ModuleLexicalSummary::from_exported_symbols(module_id, shapes).unwrap());
        }
        Ok(ResolvedImports {
            imports,
            summaries,
            diagnostics: Vec::new(),
        })
    }
}

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    assert!(
        args.len() >= 3 && args.len() % 2 == 1,
        "usage: probe ROOT (clean|reject|observe FILE)..."
    );
    let root = std::fs::canonicalize(&args[0]).unwrap();
    let ids = InMemorySessionIdAllocator::new();
    let snapshot = BuildSnapshotId::from_published_schema_str(&format!(
        "mizar-session-build-snapshot-v1:{:064x}",
        3
    ))
    .unwrap();
    let mut mismatches = 0;
    for pair in args[1..].chunks_exact(2) {
        assert!(["clean", "reject", "observe"].contains(&pair[0].as_str()));
        let path = root.join("src").join(&pair[1]);
        let module = pair[1].trim_end_matches(".miz").replace('/', ".");
        let frontend = Frontend::new(
            FrontendSourceLoader::new(DiskSourceLoader::new(&root)),
            LexicalImports {
                root: root.clone(),
                current: module.clone(),
            },
            MizarParserSeam,
        );
        let output = frontend
            .run(
                SourceUnitRequest {
                    snapshot,
                    input: SourceInput {
                        package_id: PackageId::new("lib01-probes"),
                        module_path: ModulePath::new(module),
                        normalized_path: normalize_path(&root, &path).unwrap(),
                        edition: Edition::new("2026"),
                        origin: SourceOriginInput::Disk { path },
                    },
                },
                &ids,
            )
            .unwrap();
        let recovered = output.ast.as_ref().map_or(0, |ast| {
            ast.nodes().iter().filter(|node| node.recovered).count()
        });
        let clean = output.ast.is_some() && output.diagnostics.is_empty() && recovered == 0;
        println!(
            "{}: ast={} diagnostics={} recovered={} syntax={}",
            pair[1],
            output.ast.is_some(),
            output.diagnostics.len(),
            recovered,
            if clean { "clean" } else { "rejected" }
        );
        for d in &output.diagnostics {
            println!("  {:?} at {:?}: {}", d.code, d.location, d.message);
        }
        if (pair[0] == "clean" && !clean) || (pair[0] == "reject" && clean) {
            mismatches += 1;
        }
    }
    assert_eq!(mismatches, 0, "syntax expectation mismatches");
}
