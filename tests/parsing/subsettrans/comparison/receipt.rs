// #60. Append to a scratch copy of #88's module_imports.rs test fixture.
// Only perturb the wire inputs to the production API. No reference semantics.
#[test]
fn formal_inventory() {
    use serde_json::{Value, json, to_vec};

    let w = Workspace::new();
    let (_, contract) = w.published();
    w.write("app/src/client.miz", TRANSITIVITY);
    let request = w.projection(TRANSITIVITY, &contract);
    let export = request.export().unwrap();
    let data: Value = serde_json::from_slice(&export).unwrap();
    assert_eq!(to_vec(&data).unwrap(), export);
    let p = &data["production"];
    let rows = &p["rows"];
    assert_eq!(rows.as_array().unwrap().len(), 1);
    let context = &rows[0]["context"];
    assert_eq!(context.as_array().unwrap().len(), 1);
    assert_eq!(
        p["terms"][11],
        json!({"binding":4,"id":11,"span":["theorem",74,75]})
    );
    let replay = |bytes: &[u8], stored: Option<&[u8]>| {
        request.validity_receipt(&publish_policy(), bytes, TRANSITIVE_LRAT, stored)
    };
    let saved = replay(&export, None).unwrap();
    assert_eq!(replay(&export, Some(&saved)).unwrap(), saved);
    let dir = PathBuf::from(std::env::var_os("CAPTURES").unwrap());
    fs::write(dir.join("workspace"), w.root.to_str().unwrap()).unwrap();
    fs::write(dir.join("export"), &export).unwrap();
    fs::write(dir.join("receipt"), &saved).unwrap();
    for (name, path, value) in [
        ("binding", "/production/terms/11/binding", json!(3)),
        ("missing", "/production/rows", json!([])),
        ("duplicate", "/production/rows", json!([rows[0], rows[0]])),
        ("premise", "/production/rows/0/context", {
            let mut extra = context[0].clone();
            extra["id"] = json!(1);
            extra["formula"] = rows[0]["goal"].clone();
            json!([context[0], extra])
        }),
    ] {
        let mut other = data.clone();
        *other.pointer_mut(path).unwrap() = value;
        let changed = to_vec(&other).unwrap();
        assert_ne!(changed, export);
        fs::write(dir.join(name), &changed).unwrap();
        let error = replay(&changed, None).unwrap_err();
        println!("{name} {error}");
        assert_eq!(error, "source-sequent.export.inventory_mismatch");
    }
    // The old capture is a real receipt under different disk identities.
    let foreign = fs::read(dir.join("foreign")).unwrap();
    assert_ne!(foreign, saved);
    let error = replay(&export, Some(&foreign)).unwrap_err();
    println!("foreign {error}");
    assert_eq!(error, "source-sequent.export.validity_mismatch");
}
