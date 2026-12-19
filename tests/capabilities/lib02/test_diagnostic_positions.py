"""Check saved byte provenance without invoking or rerunning the processor."""
import hashlib
from pathlib import Path
import re
import unittest


ROOT = Path(__file__).resolve().parent
RANGE = re.compile(r"start: (\d+), end: (\d+)")


def syntax_rows(log, step):
    section = log.split(f"[{step}; exit=0]\nstdout:\n", 1)[1].split("stderr:\n", 1)[0]
    rows = {}
    for line in section.splitlines():
        if not line.startswith(" "):
            name, summary = line.split(": ", 1)
            rows[name] = (summary, [])
        else:
            match = RANGE.search(line)
            if match:
                rows[name][1].append(tuple(map(int, match.groups())))
    return rows


def check_bytes(source, spans, expected):
    for start, end in spans:
        if not 0 <= start <= end <= len(source):
            raise ValueError("diagnostic outside input")
        if source[start:end] != expected:
            raise ValueError("diagnostic bytes differ")


class DiagnosticPositions(unittest.TestCase):
    def test_original_template_positions_and_hash(self):
        source = (ROOT / "template.miz").read_bytes()
        raw = (ROOT / "results.txt").read_bytes()
        self.assertEqual(hashlib.sha256(raw).hexdigest(),
                         "2ae0d6af4a3129da4ddf13e8c65e23688cd3f7dc45936ecd76de14eff00b495c")
        log = raw.decode()
        summary, spans = syntax_rows(log, "syntax")["template.miz"]
        self.assertEqual(summary, "ast=true diagnostics=3 recovered=2 syntax=rejected")
        self.assertEqual(spans, [(229, 230)] * 3)
        check_bytes(source, spans, b"T")
        self.assertEqual(source[219:222], b"[T]")
        self.assertIn(hashlib.sha256(source).hexdigest() + "  tests/capabilities/lib02/template.miz", log)

    def test_additions_match_exact_inputs_and_saved_positions(self):
        original = (ROOT / "template.miz").read_bytes()
        log = (ROOT / "z1/results.txt").read_text()
        rows = syntax_rows(log, "syntax_resume")
        cases = (
            ("template_no_brackets_t.miz", b"lib02_identity(x) -> T", [(226, 227)] * 3),
            ("template_brackets_set.miz", b"lib02_identity[T](x) -> set", []),
            ("template_no_brackets_set.miz", b"lib02_identity(x) -> set", []),
        )
        self.assertEqual(set(rows), {case[0] for case in cases})
        for name, header, expected_spans in cases:
            with self.subTest(input=name):
                source = (ROOT / "z1" / name).read_bytes()
                self.assertEqual(source, original.replace(b"lib02_identity[T](x) -> T", header))
                self.assertIn(hashlib.sha256(source).hexdigest() + "  " + name, log)
                summary, spans = rows[name]
                self.assertEqual(spans, expected_spans)
                self.assertEqual(summary, "ast=true diagnostics=3 recovered=2 syntax=rejected"
                                 if spans else "ast=true diagnostics=0 recovered=0 syntax=clean")
                check_bytes(source, spans, b"T")

    def test_misattributed_bracket_and_shifted_range_are_rejected(self):
        source = (ROOT / "template.miz").read_bytes()
        for spans, expected in (([(229, 230)], b"["), ([(219, 220)], b"T"),
                                ([(len(source), len(source) + 1)], b"T")):
            with self.subTest(spans=spans, expected=expected):
                with self.assertRaises(ValueError):
                    check_bytes(source, spans, expected)

    def test_scheme_bracket_is_a_separate_position(self):
        source = (ROOT / "scheme.miz").read_bytes()
        _, spans = syntax_rows((ROOT / "results.txt").read_text(), "syntax")["scheme.miz"]
        self.assertEqual(spans[:2], [(211, 212)] * 2)
        check_bytes(source, spans[:2], b"[")


if __name__ == "__main__":
    unittest.main()
