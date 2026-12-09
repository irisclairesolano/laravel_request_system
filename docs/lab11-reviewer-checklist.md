# Laboratory 11 - Reviewer Checklist

For Kyla Chua (assigned lab reviewer after the role exchange) and Iris Claire D. Solano (final GitHub pull
request reviewer). Tick an item only after checking it yourself.

- [ ] Backup: `mysqldump --single-transaction --quick`, exit 0, 11,563 bytes, SHA-256 `b5a98997...785f`, stored outside Git.
- [ ] Restore: empty `lab11_restore` (0 tables) before; 10 InnoDB tables after; exit 0; source never used as target.
- [ ] Integrity: rows 3/3/7 equal, table checksums equal, requests 1-3 identical.
- [ ] Recovery: original RTO 7 min 15 s, RPO 34 min 37 s; supplementary complete timed run 16 s in new database `lab11_restore_timed` (target 15 min / 24 h).
- [ ] Access: Student 2 gets 404 for Student 1's request; student status PATCH gets 403 with no change; admin can update.
- [ ] Source preservation: requests 1-3 unchanged, no `RESTORE-TEST-11`, same checksums, `.env` unchanged, port 8000 alive.
- [ ] Release rehearsal: 46 tests passed (SQLite `:memory:`), `npm run build` succeeded, 20/20 readiness checks on port 8001.
- [ ] `scripts/health-check.sh`: only the `URL` line changed; default is still port 8000.
- [ ] Git: only `scripts/health-check.sh` and `docs/lab11-*.md` committed; no `.env`, SQL dump, key or `.docx`.
- [ ] Limits stated honestly: schedule/retention not implemented; the original timer excluded two access checks, so a second complete timed run was added.

Kyla's lab review decision (Proceed / Fix): ______ (date/time: ______)
Iris's GitHub decision: see the pull request.
