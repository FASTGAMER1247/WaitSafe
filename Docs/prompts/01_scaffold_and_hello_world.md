# Task: scaffold, run locally, deploy hello-world, test a future call

Goal: prove the whole pipeline (Serverpod project, local run, Serverpod Cloud deploy, future call) before building features. This de-risks the rejection rule and the biggest technical dependency.

Steps (stop and ask before any deploy):
1. Check `serverpod` and `flutter` are installed; report versions. If the project does not exist, propose the `serverpod create` command and the Serverpod version to pin; wait for approval.
2. Start local Postgres (Docker) and the server. Record the exact commands that worked.
3. Add one trivial endpoint (`ping` returning a string) and call it from the Flutter app.
4. With my approval, deploy with the Cloud CLI (`scloud`). Verify the deployed URL responds. Record the real commands and output summary.
5. Add one trivial future call (log a line after about 30 seconds). Confirm on the DEPLOYED instance that it fires. If it does not, report exactly what happened and which plan or setting may be responsible; do not implement the fallback without approval.

Acceptance: Flutter app reaches the Cloud endpoint; future-call result recorded as VERIFIED or FAILED in `PROJECT_STATUS.md` Blockers. Update `context.yaml` > `commands` with only commands you actually ran.
