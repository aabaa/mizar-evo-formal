// #60 comparison only. Run inside the scratch Formal package at processor #88.
// Keep the processor's errors separate from the independent Tracer.
use mizar_build::planner::read_cargo_workspace;
use mizar_checker::source_sequent::check_module_references;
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
    let refs = check_module_references(&graph).map_err(|e| format!("references: {e}"))?;
    println!("{name}: references={}", refs.iter().count());
    Ok(())
}
