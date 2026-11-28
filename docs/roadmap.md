# Development order

GitHub Issues are authoritative for dependencies and completion. This is an execution guide, not another task queue.

After #1, perform #2 first: pin the upstream specification and inventory supported fragments. Candidate revision is recorded in #2, not approved by this document.

After #2, #3 (library/capability probes) and #4 (FOL syntax) can proceed independently. For one spare local slot, prefer #4 then #5 and #6 while the upstream runtime is unavailable; #3 can still draft definitions and probe available routes. #8 can start after #4, alongside #5. #9 follows #8; #10 waits for #2/#3/#4/#8. #7 follows #5/#6. These are opportunities, not instructions to run multiple agents on the same slot.

Next, #11 follows #6/#9, #12 follows #6/#9/#11, and #14 follows #5/#6/#8/#9/#11/#12. #13 extends the formal fragment after #11/#12 and is not a prerequisite for the initial #14 fragment.

Tracer implementation: #15 after #3/#8/#10; #16 after #9/#11/#12/#15; #17 after #14/#16. #18 after #10, in parallel with #15 when resources permit. #20 after #2/#8/#10; grow tests alongside implementation. #19 follows #17/#18.

Algorithm semantics and assurance: #21 after #6/#14; #22 after #17/#21; #23 after #14/#21; #24 after #17/#22/#23; #25 after #7/#19; #26 after #20/#24/#25.

Do not treat a drafted prerequisite as mechanically proved. A dependent draft can proceed only against a reviewed stable interface when its acceptance criteria do not require a missing proof or runtime. Explicitly record blocked execution or verification; never close an issue by waiving required acceptance criteria. Recheck issue state and shared-file ownership before dispatch.

## First local dispatch

After bootstrap review/merge, assign #2. Record the exact reviewed upstream commit, chapter/grammar correspondence, a small initial fragment, capability status and unknowns. Do not implement Tracer or change upstream in this task. Submit a PR referencing #2 with actual checks and blockers.
