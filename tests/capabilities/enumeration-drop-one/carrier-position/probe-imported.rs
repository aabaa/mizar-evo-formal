// #60 comparison only. Run inside the scratch Formal package at processor #88.
// Keep the processor's errors separate from the independent Tracer.
use mizar_build::planner::read_cargo_workspace;
use mizar_resolve::{imports::ModuleResolver, resolved_ast::ModuleId};
use mizar_session::{
    BuildSnapshotId, InMemorySessionIdAllocator, ModulePath, WorkspaceRoot, hash_text,
};

fn main() -> Result<(), String> {
    let root = std::env::current_dir().unwrap();
    let workspace = WorkspaceRoot::new(root.to_str().unwrap());
    let packages = read_cargo_workspace(&workspace, &"0.1.0".parse().unwrap())?;
    let name = std::env::args().nth(1).expect("module path");
    let package = packages.values().find(|p| p.workspace_member).unwrap();
    let entry = ModuleId::new(package.package_id.clone(), ModulePath::new(&name));
    let text = std::fs::read_to_string(format!("src/{}.miz", name.replace('.', "/"))).unwrap();
    // Fixture identity, not an authenticated build snapshot.
    let snapshot = BuildSnapshotId::from_published_schema_str(&format!(
        "mizar-session-build-snapshot-v1:{:064x}",
        3
    ))
    .unwrap();
    let graph = ModuleResolver::load(
        &workspace,
        &entry,
        hash_text(&text),
        snapshot,
        &InMemorySessionIdAllocator::new(),
        &Default::default(),
    )
    .map_err(|e| format!("load: {e}"))?;
    println!("loaded {name}");
    let sequence = mizar_checker::source_sequent::check_imported_definitions(&graph)?;
    println!("collected {}", sequence.items().len());
    let (schema, basis) = mizar_kernel::checker::check_definitions(&sequence)?;
    println!("kernel {schema} {basis:?}");
    // A block has no top-level citations. Bind its witnesses, scoped
    // references and definition indices to the checked sequence too.
    for i in 0..sequence.items().len() {
        if let Some(steps) = sequence.proof(i) {
            println!("steps {i} {steps:?}");
        }
    }
    let policy = mizar_proof::policy::VerifierPolicy::release();
    let views = mizar_proof::status::check_imported_registration_views(&graph, snapshot, &policy)?;
    println!("registration views {}", views.len());
    // These are the collector's candidates and citations, never proof receipts.
    let indexed = std::env::args().nth(2).as_deref() == Some("indexed");
    for (i, item) in sequence.items().iter().enumerate() {
        if indexed {
            print!("{i} ");
        }
        println!("{} {} {:?}", item.symbol.module().path().as_str(),
                 item.symbol.local().as_str(), item.citations);
    }
    Ok(())
}
