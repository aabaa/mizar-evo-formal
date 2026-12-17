# Test reference resolution and the selected set entry on the same graph.
sed '/    let refs =/,$d' "$root/$P/imports.rs" > "$W/probe/selected.rs"
cat >> "$W/probe/selected.rs" <<'RS'
    println!("loaded {name} {}", graph.imports().summaries().len());
    println!(
        "references {}",
        check_module_references(&graph)?.iter().count()
    );
    let (arena, origins) = mizar_checker::source_sequent::check_module_set_algorithm(&graph)?;
    println!("typed {} {}", arena.len(), origins.len());
    Ok(())
}
RS
printf '[[bin]]\nname="selected"\npath="selected.rs"\n' >> "$W/probe/Cargo.toml"
(cd "$W/probe" && cargo build --locked --offline --bin selected)
