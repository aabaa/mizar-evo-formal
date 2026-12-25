"""Offline, synthetic contract tests only; no runtime producer or public API.

Read fixed source bytes, never import/compile/call either Rust candidate.
The supplied fields below are fictional. Consistency never releases HOLD.
"""

from copy import deepcopy
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import unittest


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SOURCE_REV = "e196ab5c1df4adfec86a97d7b5d15cca5fbc1399"
FORMAL_REV = "94a252c69d40df8a67623819ed0169b890e5fdd4"
BASE_REV = "fd458ffe891dafd8d5df366fe98b8bf5cf276693"
MANIFEST_SHA = "7c3f267e8518bc62eae4bce279cc9ac6bb9827a972891532804200755efcc449"
FORMAL_SHA = "1fca656bdf4b4d92c5f275c24f398d76f771fc22304849150339d5beb8334f90"
BASE_SHA = "9f29d1630f7235d46bd5f11ca6d40384f684cefc82e5356450bf21d7a643f451"
EXPECTED_SHA = "54b25ef6e6bf8e1f81823132713c4a7f208ca238070bd39cb07a11446652b768"
SYNTHETIC = "synthetic-contract-fixture; not an observation"
TAG = "pure-set-rank2-mask-v1"

# Source coordinates, not fabricated resolver or CFG identifiers.
ANCHORS = {
    "parameters": ("checker/rup.miz", 93, 3356, 3389,
                   "let V, C0, records, limit be set;"),
    "algorithm": ("checker/rup.miz", 94, 3392, 3431,
                  "algorithm ec_rup(V, C0, records, limit)"),
    "atom": ("checker/rup.miz", 97, 3496, 3514, "fol_natural(limit)"),
    "not": ("checker/rup.miz", 97, 3492, 3514, "not fol_natural(limit)"),
    "definition": ("formal/fol/syntax.miz", 194, 4491, 4531,
                   "pred FolNaturalDef: fol_natural(n) means"),
    "next": ("checker/rup.miz", 97, 3522, 3538, "rup_variables(V)"),
    "error": ("checker/rup.miz", 98, 3599, 3628,
              "return ec_error(fol_zero, C0)"),
    "or_2": ("checker/rup.miz", 97, 3518, 3538, "not rup_variables(V)"),
    "or_3": ("checker/rup.miz", 98, 3548, 3567, "not ec_sequence(C0)"),
    "or_4": ("checker/rup.miz", 98, 3571, 3595, "not ec_sequence(records)"),
}
BINDING = {
    "selection": "hypothetical-only",
    "formal_revision": FORMAL_REV,
    "symbol": "verification/r03/fol_natural.rs::fol_natural",
    "formal_sha256": FORMAL_SHA,
    "base_revision": BASE_REV,
    "base_path": "stdlib/candidates/rank2.rs",
    "base_sha256": BASE_SHA,
}
MAPPING = {
    "source_revision": SOURCE_REV,
    "manifest_sha256": MANIFEST_SHA,
    "anchors": ANCHORS,
    "static_review": "https://github.com/aabaa/mizar-evo/pull/249#issuecomment-8013922067",
    "projection_revision": "b3b09b2cba2c69a6cbf108e8021939ef1c9dd419",
}

# Ground descriptions only, not a decoder, set engine or predicate simulation.
# JSON lists here describe the four pure sets; they are not a runtime codec.
DECODED = ([], [[]], [[[]]], [[], [[]]])
STAGES = ("value", "boolean", "negation", "branch")
CONSISTENT = ("STATIC_CONSISTENT", "HOLD")
INCONSISTENT = ("STATIC_INCONSISTENT", "HOLD")


def _json(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)


def _same(actual, expected):
    # JSON equality also distinguishes true from 1 and false from 0.
    if _json(actual) != _json(expected):
        raise ValueError("static field mismatch")


def _keys(value, names):
    if type(value) is not dict or set(value) != set(names.split()):
        raise ValueError("missing or additional field")


def _text(value):
    if type(value) is not str or not value.strip():
        raise ValueError("missing identity or payload")


def _check_sources(files, manifest, formal, base, expected):
    """Exact bytes only. Revision provenance is the cited custody assumption."""
    for data, digest in ((manifest, MANIFEST_SHA), (formal, FORMAL_SHA),
                         (base, BASE_SHA), (expected, EXPECTED_SHA)):
        _same(sha256(data).hexdigest(), digest)
    rows = [line.split("  ") for line in manifest.decode("ascii").splitlines()]
    _same(len(rows), 9)
    _same(sorted(files), [path for _, path in rows])
    for digest, path in rows:
        _same(sha256(files[path]).hexdigest(), digest)
    for path, line, start, end, spelling in ANCHORS.values():
        _same(files[path][start:end].decode("utf-8"), spelling)
        _same(files[path][:start].count(b"\n") + 1, line)
    # Reuse the existing independent expectation table as text, without Rust.
    rows = re.findall(r"\(([0-3]), (true|false)\)", expected.decode("utf-8"))
    _same(rows, [("0", "true"), ("1", "true"), ("2", "false"), ("3", "true")])
    return tuple(value == "true" for _, value in rows)


def _check_contract(request, record, expectations):
    """Test-local schema sketch; even a matching record is never authenticated."""
    try:
        _keys(request, "kind invocation_id input processor value_id result_id")
        _same(request["kind"], SYNTHETIC)
        for key in ("invocation_id", "processor", "value_id", "result_id"):
            _text(request[key])
        inputs = request["input"]
        _keys(inputs, "V C0 records limit")
        _same(inputs["V"], [])
        _same(inputs["C0"], [[]])
        # This row is explicitly fictional, not a choice of the pilot records.
        _keys(inputs["records"], "synthetic_row_content")
        _text(inputs["records"]["synthetic_row_content"])
        value = inputs["limit"]
        _keys(value, "tag signed_mask decoded")
        _same(value["tag"], TAG)
        mask = value["signed_mask"]
        if type(mask) is not int or not 0 <= mask <= 3:
            raise ValueError("unsupported encoding: no decision")
        _same(value["decoded"], DECODED[mask])
        _keys(record, "kind mapping binding value boolean negation branch")
        _same(record["kind"], SYNTHETIC)
        _same(record["mapping"], MAPPING)
        _same(record["binding"], BINDING)
        connection = {
            "invocation_id": request["invocation_id"],
            "input_sha256": sha256(_json(inputs).encode()).hexdigest(),
            "processor": request["processor"],
            "occurrence": ANCHORS["atom"],
            "binding": BINDING,
            "value_id": request["value_id"],
            "result_id": request["result_id"],
        }
        for stage in STAGES:
            _keys(record[stage], "kind connection supplied")
            _same(record[stage]["kind"], SYNTHETIC)
            _same(record[stage]["connection"], connection)
        _same(record["value"]["supplied"], {
            "argument_position": 4, "parameter": "limit", "declared_type": "set",
            "value": value,
        })
        # Compare supplied fields with the independent table. Never fill them.
        atom = expectations[mask]
        _same(record["boolean"]["supplied"], atom)
        _same(record["negation"]["supplied"], {
            "occurrence": ANCHORS["not"], "boolean": not atom,
        })
        _same(record["branch"]["supplied"], {
            "from": ANCHORS["not"], "negated_boolean": not atom,
            "successor": ANCHORS["next" if atom else "error"],
            "stop": "before-successor-evaluation",
            "remaining_or": [
                {"occurrence": ANCHORS[key],
                 "status": "unobserved" if atom else "skipped", "value": None}
                for key in ("or_2", "or_3", "or_4")
            ],
            "composite_guard": "undecided" if atom else "true-by-short-circuit",
            "return_execution": "unobserved",
        })
        return CONSISTENT
    except (KeyError, ValueError, TypeError, IndexError):
        return INCONSISTENT


def _fixture(mask):
    """Fictional fields for schema tests, not a collector or host execution."""
    request = {
        "kind": SYNTHETIC, "invocation_id": "synthetic-call-A",
        "processor": "synthetic-processor; no runtime selected",
        "value_id": "synthetic-value-A", "result_id": "synthetic-result-A",
        "input": {"V": [], "C0": [[]],
                  "records": {"synthetic_row_content": "fictional complete row A"},
                  "limit": {"tag": TAG, "signed_mask": mask,
                            "decoded": deepcopy(DECODED[mask])}},
    }
    connection = {
        "invocation_id": request["invocation_id"],
        "input_sha256": sha256(_json(request["input"]).encode()).hexdigest(),
        "processor": request["processor"], "occurrence": ANCHORS["atom"],
        "binding": deepcopy(BINDING), "value_id": request["value_id"],
        "result_id": request["result_id"],
    }
    # Independent hand-specified branch fixtures for each ground mask.
    atom, negated, successor, status, guard = (
        (True, False, "next", "unobserved", "undecided"),
        (True, False, "next", "unobserved", "undecided"),
        (False, True, "error", "skipped", "true-by-short-circuit"),
        (True, False, "next", "unobserved", "undecided"),
    )[mask]
    supplied = {
        "value": {"argument_position": 4, "parameter": "limit",
                  "declared_type": "set", "value": deepcopy(request["input"]["limit"])},
        "boolean": atom,
        "negation": {"occurrence": ANCHORS["not"], "boolean": negated},
        "branch": {
            "from": ANCHORS["not"], "negated_boolean": negated,
            "successor": ANCHORS[successor], "stop": "before-successor-evaluation",
            "remaining_or": [{"occurrence": ANCHORS[key], "status": status, "value": None}
                             for key in ("or_2", "or_3", "or_4")],
            "composite_guard": guard, "return_execution": "unobserved",
        },
    }
    record = {"kind": SYNTHETIC, "mapping": deepcopy(MAPPING), "binding": deepcopy(BINDING)}
    record.update({stage: {"kind": SYNTHETIC, "connection": deepcopy(connection),
                           "supplied": supplied[stage]} for stage in STAGES})
    return request, record


class StaticConnectionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        # Required explicit external read-only inputs; no downloads or fallback.
        source_root = Path(os.environ["R03_SOURCE_ROOT"])
        base_path = Path(os.environ["R03_BASE_CANDIDATE"])
        cls.manifest = (HERE / "sources.sha256").read_bytes()
        paths = [row.split("  ")[1] for row in cls.manifest.decode().splitlines()]
        cls.files = {path: (source_root / path).read_bytes() for path in paths}
        cls.formal = (HERE / "fol_natural.rs").read_bytes()
        cls.base = base_path.read_bytes()
        cls.expected = (HERE / "expected.rs").read_bytes()
        cls.expectations = _check_sources(cls.files, cls.manifest, cls.formal,
                                          cls.base, cls.expected)

    def reject(self, request, record):
        self.assertEqual(_check_contract(request, record, self.expectations), INCONSISTENT)

    def test_fixed_sources_and_current_tree_mapping(self):
        current = {path: (ROOT / path).read_bytes() for path in self.files}
        self.assertEqual(current, self.files)
        self.assertEqual(self.expectations, (True, True, False, True))

    def test_missing_or_changed_source_and_candidate_bytes(self):
        for path in self.files:
            for missing in (True, False):
                with self.subTest(path=path, missing=missing):
                    files = dict(self.files)
                    if missing:
                        del files[path]
                    else:
                        files[path] += b"\n"
                    with self.assertRaises(ValueError):
                        _check_sources(files, self.manifest, self.formal, self.base, self.expected)
        for index in range(4):
            with self.subTest(changed_artifact=index):
                artifacts = [self.manifest, self.formal, self.base, self.expected]
                artifacts[index] += b"\n"
                with self.assertRaises(ValueError):
                    _check_sources(self.files, *artifacts)

    def test_four_synthetic_contracts_only(self):
        for mask in range(4):
            with self.subTest(mask=mask):
                request, record = _fixture(mask)
                before = deepcopy((request, record))
                self.assertEqual(_check_contract(request, record, self.expectations), CONSISTENT)
                self.assertEqual((request, record), before)

    def test_every_required_field_missing_fails_closed(self):
        def omissions(value, path=()):
            if isinstance(value, dict):
                for key, child in value.items():
                    yield path + (key,)
                    yield from omissions(child, path + (key,))
            elif isinstance(value, list):
                for index, child in enumerate(value):
                    yield from omissions(child, path + (index,))
        for side in (0, 1):
            pair = _fixture(3)
            for path in omissions(pair[side]):
                with self.subTest(side=side, path=path):
                    changed = deepcopy(pair)
                    target = changed[side]
                    for key in path[:-1]:
                        target = target[key]
                    del target[path[-1]]
                    self.reject(*changed)

    def test_each_stage_requires_same_call_input_value_result_binding(self):
        for stage in STAGES:
            for key in _fixture(3)[1][stage]["connection"]:
                with self.subTest(stage=stage, key=key):
                    request, record = _fixture(3)
                    record[stage]["connection"][key] = "swapped-or-stale"
                    self.reject(request, record)
        # Agreement among all supplied fields cannot override the frozen request.
        for key in ("invocation_id", "input_sha256", "value_id", "result_id"):
            with self.subTest(all_stages=key):
                request, record = _fixture(3)
                for stage in STAGES:
                    record[stage]["connection"][key] = "same-but-wrong"
                self.reject(request, record)

    def test_stale_mapping_and_selected_implementation(self):
        for section in ("mapping", "binding"):
            for key in _fixture(3)[1][section]:
                with self.subTest(section=section, key=key):
                    request, record = _fixture(3)
                    record[section][key] = "stale"
                    self.reject(request, record)
        request, record = _fixture(3)
        record["mapping"]["anchors"]["atom"] = ANCHORS["not"]
        self.reject(request, record)

    def test_exact_fourth_set_argument_no_l58_type_transfer(self):
        for key, wrong in (("argument_position", 3), ("parameter", "records"),
                           ("declared_type", "natural"), ("declared_type", "L58 implicit")):
            with self.subTest(key=key, wrong=wrong):
                request, record = _fixture(3)
                record["value"]["supplied"][key] = wrong
                self.reject(request, record)

    def test_invalid_encoding_has_no_boolean_or_branch_credit(self):
        for key, wrong in (("tag", None), ("tag", "ordinal"), ("signed_mask", -1),
                           ("signed_mask", 4), ("signed_mask", (1 << 100) + 3),
                           ("signed_mask", -(1 << 127)), ("signed_mask", 1 << 127),
                           ("signed_mask", True), ("signed_mask", "3"),
                           ("signed_mask", 3.0), ("decoded", None)):
            with self.subTest(key=key, wrong=wrong):
                request, record = _fixture(3)
                request["input"]["limit"][key] = wrong
                record["value"]["supplied"]["value"][key] = wrong
                # Even consistent input labels do not repair invalid encoding.
                for stage in STAGES:
                    record[stage]["connection"]["input_sha256"] = sha256(
                        _json(request["input"]).encode()).hexdigest()
                self.reject(request, record)

    def test_raw_mask_two_is_not_ordinal_two(self):
        for original, swapped in ((2, 3), (3, 2)):
            for stage in STAGES:
                with self.subTest(original=original, stage=stage):
                    request, record = _fixture(original)
                    record[stage]["supplied"] = _fixture(swapped)[1][stage]["supplied"]
                    self.reject(request, record)

    def test_wrong_negation_edges_or_short_circuit(self):
        for mask in (2, 3):
            mutations = [
                ("successor", ANCHORS["error" if mask == 3 else "next"]),
                ("from", ANCHORS["atom"]), ("negated_boolean", mask == 3),
                ("stop", "after-successor-evaluation"),
                ("composite_guard", "false"), ("return_execution", "executed"),
                ("remaining_or", []),
            ]
            for key, wrong in mutations:
                with self.subTest(mask=mask, key=key):
                    request, record = _fixture(mask)
                    record["branch"]["supplied"][key] = wrong
                    self.reject(request, record)
            for index in range(3):
                for key, wrong in (("status", "evaluated"), ("value", True),
                                   ("status", "unobserved" if mask == 2 else "skipped")):
                    with self.subTest(mask=mask, operand=index, key=key):
                        request, record = _fixture(mask)
                        record["branch"]["supplied"]["remaining_or"][index][key] = wrong
                        self.reject(request, record)

    def test_incomplete_proposal_or_swapped_complete_input(self):
        for records in (None, {"length": 1}, {"synthetic_row_content": ""},
                        {"synthetic_row_content": "different complete row B"}):
            with self.subTest(records=records):
                request, record = _fixture(3)
                request["input"]["records"] = records
                self.reject(request, record)

    def test_observation_claims_and_hold_overrides_are_rejected(self):
        for side in (0, 1):
            pair = _fixture(3)
            pair[side]["kind"] = "actual-runtime-observation"
            self.reject(*pair)
        for key, value in (("hold", "GO"), ("runtime_accepted", True),
                           ("observed_boolean", True), ("cfg_id", 14)):
            request, record = _fixture(3)
            record[key] = value
            self.reject(request, record)
        request, record = _fixture(3)
        record["boolean"]["supplied"] = 1
        self.reject(request, record)


if __name__ == "__main__":
    unittest.main(verbosity=2)
