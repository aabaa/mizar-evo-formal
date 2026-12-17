# Sourced by public.sh --set-151 in its locked Formal package. Use the
# processor team's external comparison providers only at their reviewed bytes.
cp "${SET_HOST:?absolute path to the external #151 host.rs}" "$W/host.rs"
(cd "$W" && echo '14682cf78299c9dccac0b6d34ff6948eed7c25a95fd26286046a706dd400cdad  host.rs' | sha256sum -c -)
mkdir -p "$W/probe/src"
(
  cd "$W/probe"
  printf '[package]\nname="linked"\nversion="0.1.0"\nedition="2024"\n[dependencies]\n' > Cargo.toml
  for dep in build checker codegen core resolve session; do
    echo "mizar-$dep = { path = \"../processor/crates/mizar-$dep\" }" >> Cargo.toml
  done
  cp "$W/processor/Cargo.lock" .
  sed '/    let refs =/,$d' "$root/$P/imports.rs" > src/main.rs
  cat >> src/main.rs <<'RS'
    println!("loaded {name} {}", graph.imports().summaries().len());
    println!("references {:?}", check_module_references(&graph).map(|r| r.iter().count()));
    let (typed, origins) = mizar_checker::source_sequent::check_module_set_algorithm(&graph)?;
    println!("typed {} {}", typed.len(), origins.len());
    let core = mizar_core::elaborator::lower_module_set_algorithm(&graph)?;
    let cfg = mizar_core::control_flow::build_control_flow_ir(&core);
    println!("core {} {} {} {} {} {} cfg {:?}", core.algorithms().len(),
        core.algorithm_statements().len(), core.terms().len(), core.formulas().len(),
        core.diagnostics().len(), core.obligation_seeds().len(),
        cfg.flows.iter().map(|(_, f)| f.diagnostics.len()).collect::<Vec<_>>());
    let (rust, slots) = mizar_codegen::emit_set_comparison(&core)?;
    for (i, site) in slots.iter().enumerate() {
        let mizar_core::core_ir::CoreTermKind::Apply { functor, args } =
            &core.terms().get(*site).unwrap().kind else { panic!() };
        let (original, symbols) = graph.source(functor.module()).unwrap();
        let origin = symbols.symbols().get(functor).unwrap();
        println!("op{i} {} {} {} {} {:?} {:?}", functor.module().path().as_str(),
            origin.primary_spelling(), args.len(), functor.local().as_str(),
            origin.origin().anchor(), original.source_id());
    }
    let dir = std::path::PathBuf::from(std::env::args().nth(2).unwrap());
    for (file, text) in [("generated.rs", rust), ("core.log", core.debug_text()),
                         ("cfg.log", cfg.debug_text())] {
        std::fs::write(dir.join(file), text).unwrap();
    }
    Ok(())
}
RS
  export CARGO_TARGET_DIR="$W/target"
  cargo build --offline
  cargo build --offline --locked
)

mod=tests.parsing.subsettrans
for id in full prefix; do
  out="$W/$id-run"
  mkdir "$out"
  cp "$W/$id" "src/$P/singleton.miz"
  run "$id-caller" fail linked "$mod.calls" "$out"
  printf 'loaded %s.calls 8\nreferences Ok(33)\n' "$mod" | cmp - "$W/$id-caller.out"
  echo 'Error: "subset.source.unsupported_or_inconsistent"' | cmp - "$W/$id-caller.err"
  run "$id-linked" pass linked "$mod.singleton" "$out"
  [[ ! -s $W/$id-linked.err ]]
  refs='Ok(20)'
  if [[ $id = full ]]; then refs='Err("name.unresolved: A1")'; fi
  head -4 "$W/$id-linked.out" | cmp - <(printf 'loaded %s.singleton 7\nreferences %s\ntyped 54 19\ncore 1 6 34 15 0 0 cfg [0]\n' "$mod" "$refs")
  # Bind every opN to the ordered module, declaration, arity and source anchor.
  tail -n +5 "$W/$id-linked.out" > "$out/slots"
  (
    cd "$out"
    sha256sum -c - <<'HASHES'
0180617b55a8e8f3ccf11823d858d2f71aba9a51019d0b96669a1bed13721246  slots
fd005e93b267edb59808e9c84839cc703e5a39095b380947445b99967d45185f  generated.rs
HASHES
    run "$id-bare" fail rustc --edition=2024 --crate-type lib generated.rs
    for i in {0..7}; do
      grep -Fxq "error[E0425]: cannot find function \`op$i\` in this scope" "$W/$id-bare.err"
    done
    cat generated.rs "$W/host.rs" > main.rs
    run "$id-compile" pass rustc --edition=2024 main.rs -o observe
    run "$id-run" pass ./observe
    [[ ! -s $W/$id-run.err ]]
    cat "$W/$id-run.out"
    cmp - "$W/$id-run.out" <<'EXPECTED'
raw_is_zero=true
raw_is_zero=true
0=Some(0), 1=None, 2=precondition refused
EXPECTED
  )
done
for file in generated.rs core.log cfg.log; do
  cmp "$W/full-run/$file" "$W/prefix-run/$file"
done

# Change the domain test to use the raw default. Same slots, still typed.
# The emitted code incorrectly returns Some(0) at 1. The observer must fail.
mkdir "$W/raw-key"
sed 's/if i in pc_length(R)/if raw in pc_length(R)/' "$W/full" > "src/$P/singleton.miz"
run raw-key pass linked "$mod.singleton" "$W/raw-key"
tail -n +5 "$W/raw-key.out" | cmp - "$W/full-run/slots"
(
  cd "$W/raw-key"
  echo '9774be90619890f4b7da7c86a323d2c0533cfcd41ddd4def5654c3ffb315beae  generated.rs' | sha256sum -c -
  cat generated.rs "$W/host.rs" > main.rs
  run raw-compile pass rustc --edition=2024 main.rs -o observe
  rc=0
  ./observe > "$W/raw-run.out" 2> "$W/raw-run.err" || rc=$?
  echo "$rc" > "$W/raw-run.status"
  echo "raw-run ($rc)"
  [[ $rc = 101 ]]
  printf 'raw_is_zero=true\nraw_is_zero=true\n' | cmp - "$W/raw-run.out"
  line=$(grep -nF 'assert_eq!(miss,' main.rs | cut -d: -f1)
  grep -Fq "panicked at main.rs:$line:" "$W/raw-run.err"
  grep -Fq 'assertion `left == right` failed' "$W/raw-run.err"
)
cp "$W/full" "src/$P/singleton.miz"

# Independent R would need the strict importing pair and every layer
# up to pilot_reference. Try the checker entry separately on the same
# sources. Never substitute a preselected production row for a failed run.
(
  mkdir -p "$W/tracer/src"
  cp Cargo.toml Cargo.lock "$W/tracer/"
  touch "$W/tracer/src/lib.rs"
  # Preserve the historical strict closure and its exact import counts.
  git -C "$root" archive 82b1a6057670cb3a5f87285f550f2aabad5223db \
    "$P"/{head,group,words,cursor,restricted,whole,rows,terms,reference,check}.miz | tar -xC "$W/tracer/src"
  (cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz \
    source/{syntax,parsing}.miz "$W/tracer/src/")
  cd "$W/tracer"
  for entry in whole terms reference check; do
    case "$entry" in
      whole) count=11 ;;
      terms) count=13 ;;
      reference) count=14 ;;
      check) count=15 ;;
    esac
    run "strict-$entry" fail linked "$mod.$entry" "$PWD"
    printf 'loaded %s.%s %s\nreferences Err("name.unsupported-signature")\n' "$mod" "$entry" "$count" |
      cmp - "$W/strict-$entry.out"
    echo 'Error: "algorithms.unsupported_source_types"' | cmp - "$W/strict-$entry.err"
  done
  for command in check build; do
    run "tracer-$command" 'formal: fol.syntax: name.unsupported-signature' cargo mizar "$command" --locked --offline
  done
)
