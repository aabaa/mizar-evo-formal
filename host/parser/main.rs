// HOST-01 external syntax launcher. Build only against the specification pin.
// No resolver, checker, Core/typed AST, FOL, proof or runtime dependencies.
use mizar_frontend::{
    lexical_env::{
        FrontendLexicalEnvironmentError, LexicalEnvironmentRequest, LexicalSummaryProvider,
        ResolvedImports,
    },
    orchestration::Frontend,
    parsing::MizarParserSeam,
    source::{FrontendSourceLoader, SourceUnitRequest},
};
use mizar_session::{
    BuildSnapshotId, CommentKind, DiskSourceLoader, Edition, InMemorySessionIdAllocator,
    ModulePath, PackageId, SourceInput, SourceOriginInput, TextRange, normalize_path,
};
use serde_json::{Value, json};
use std::io::{Read, Write};

const PIN: &str = "22d63fd0673b9b00e589ef4c363f67ca350277ec";
struct NoImports;
impl LexicalSummaryProvider for NoImports {
    fn resolve_imports(
        &self,
        _: &LexicalEnvironmentRequest<'_>,
    ) -> Result<ResolvedImports, FrontendLexicalEnvironmentError> {
        // No filesystem search or invented summaries; upstream reports missing imports.
        Ok(ResolvedImports {
            imports: vec![],
            summaries: vec![],
            diagnostics: vec![],
        })
    }
}
fn hex(bytes: &[u8]) -> String {
    bytes.iter().map(|b| format!("{b:02x}")).collect()
}
fn run() -> Result<(), Box<dyn std::error::Error>> {
    let mut bytes = Vec::new();
    std::io::stdin()
        .take(8 * 1024 * 1024 + 1)
        .read_to_end(&mut bytes)?;
    if bytes.len() > 8 * 1024 * 1024 {
        return Err("input byte limit".into());
    }
    let text = std::str::from_utf8(&bytes)?;
    let root = std::env::current_dir()?;
    let path = root.join("src/input.miz");
    let input = SourceInput {
        package_id: PackageId::new("host01-syntax"),
        module_path: ModulePath::new("input"),
        normalized_path: normalize_path(&root, &path)?,
        edition: Edition::new("2026"),
        origin: SourceOriginInput::OpenBuffer {
            uri: format!("file://{}", path.display()),
            expected_version: 0,
            actual_version: 0,
            text: text.into(),
        },
    };
    // This ID is session-local, never a source/declaration identity.
    let snapshot = BuildSnapshotId::from_published_schema_str(&format!(
        "mizar-session-build-snapshot-v1:{:064x}",
        18
    ))?;
    let output = Frontend::new(
        FrontendSourceLoader::new(DiskSourceLoader::new(&root)),
        NoImports,
        MizarParserSeam,
    )
    .run(
        SourceUnitRequest {
            snapshot,
            input: input.clone(),
        },
        &InMemorySessionIdAllocator::new(),
    )?;
    let range = |start: usize, end: usize| -> Result<Value, Box<dyn std::error::Error>> {
        let original = match &output.source.loading_map {
            Some(map) => {
                map.original_range_for_loaded(output.source.source_id, TextRange { start, end })
                    .map_err(|e| format!("{e:?}"))?
                    .original
            }
            None => TextRange { start, end },
        };
        Ok(json!([original.start, original.end]))
    };
    let ast = output.ast.as_ref().map(|ast| -> Result<Value, Box<dyn std::error::Error>> {
        let nodes = ast.nodes().iter().map(|node| -> Result<Value, Box<dyn std::error::Error>> {
            Ok(json!({"kind": node.kind, "range": range(node.range.start, node.range.end)?,
                "children": node.children.iter().map(|id| id.index()).collect::<Vec<_>>(), "recovered": node.recovered}))
        }).collect::<Result<Vec<_>, _>>()?;
        Ok(json!({"nodes": nodes, "root": ast.root().map(|id| id.index()),
            "token_nodes": ast.token_nodes().iter().map(|id| id.index()).collect::<Vec<_>>()}))
    }).transpose()?;
    let comments = output
        .preprocessed
        .comments
        .iter()
        .map(|c| -> Result<Value, Box<dyn std::error::Error>> {
            let kind = match c.kind {
                CommentKind::SingleLine => "SingleLine",
                CommentKind::MultiLine => "MultiLine",
                CommentKind::Documentation => "Documentation",
                _ => return Err("unsupported upstream comment kind".into()),
            };
            Ok(json!({"kind": kind, "range": range(c.source_range.start, c.source_range.end)?}))
        })
        .chain(output.preprocessed.doc_comments.iter().map(|c| {
            Ok(json!({"kind": "Documentation",
                        "range": range(c.source_range.start, c.source_range.end)?}))
        }))
        .collect::<Result<Vec<_>, _>>()?;
    let diagnostics = output
        .diagnostics
        .iter()
        .map(|d| format!("{d:?}"))
        .collect::<Vec<_>>();
    // Retain upstream internal storage separately as inspection evidence, never
    // advertise it as an independent AST or production obligation export.
    let storage = json!({
        "source_hex": hex(&output.source.canonical_open_buffer_bytes(&input).ok_or("source storage unavailable")?),
        "preprocessed_hex": hex(&output.preprocessed.canonical_bytes().ok_or("preprocess storage unavailable")?),
        "tokens_hex": hex(&output.tokens.canonical_bytes().ok_or("token storage unavailable")?),
    });
    let export = json!({"format": "host01/syntax-export-v2", "upstream": PIN, "edition": "2026",
        "source_hex": hex(&bytes), "ast": ast, "comments": comments, "diagnostics": diagnostics,
        "imports": output.preprocessed.import_stubs.len(),
        "local_symbols": output.tokens.local_declarations.user_symbols.len(),
        "storage": storage});
    std::io::stdout().write_all(&serde_json::to_vec(&export)?)?;
    Ok(())
}
fn main() {
    if let Err(error) = run() {
        eprintln!("{error}");
        std::process::exit(2);
    }
}
