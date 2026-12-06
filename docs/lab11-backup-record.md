# Laboratory 11 - Backup Record

Branch `lab11-backup-restore`, created from the reviewed Laboratory 10 revision (`origin/main` at
`51fff48a2ae91dd8679d1d8e8d61cc2c5cff052d`, which contains the approved commit
`e59a2c263e8692549b9162841f6e703eb564479d`). Times are PHT (UTC+8). Database timestamps in
MariaDB are stored in UTC (for example `01:56:22` is 09:56:22 PHT).

## Source baseline (fictional data only)

| Item | Value |
|---|---|
| Source database | `laravel_request_lab10` on 127.0.0.1:3306 (MariaDB 10.4.32) |
| Engine of all 10 tables | InnoDB |
| Rows before backup | users 3, requests 3, migrations 7, sessions 0, other tables 0 |
| New record | ID 3, `BACKUP-LAB-11`, owner user ID 1 (Student 1), quantity 1, status `approved` (set by the administrator) |
| Existing records | ID 1 `MON-LAB-10`, ID 2 `MON-RECOVERY-10`, both owner user ID 1, approved |
| Test writes | paused for the source application from the baseline until the end of the exercise |

## Backup

| Item | Value |
|---|---|
| Method | `mysqldump --single-transaction --quick` (database-native logical backup of InnoDB tables) |
| Command (sanitized) | `mysqldump --single-transaction --quick -u root laravel_request_lab10 > /c/DevOpsBackups/Lab11/lab11_backup.sql` |
| Account | local fictional lab account `root`; it has no password in this isolated laboratory, so none is typed |
| Start / end | 2026-12-06 09:58:38 / 09:58:39 (+0800) |
| Exit status | 0 |
| File | `C:\DevOpsBackups\Lab11\lab11_backup.sql`, 11,563 bytes, outside the Git repository |
| SHA-256 | `b5a98997c10fd960226e0cd42d7ed5c359f67176d7b528201bfecfe48a55785f` |
| Contents (counts only) | 10 `CREATE TABLE`, 3 `INSERT` statements, no `DROP DATABASE` |
| Access | folder inheritance removed; only the current user, SYSTEM and Administrators have access |
| Recovery point | 2026-12-06 09:58:38 (start of the single-transaction snapshot) |

The SQL file is never committed to Git, and its contents are not shown in documents because the
`users` table contains password hashes.

## Proposed (not implemented) schedule and retention

- Daily full backup at a quiet time; keep the last 7 daily copies; verify the SHA-256 of every copy.
- Restore test of the newest backup into a separate database at least once a week.
- Access: only the project owners; never stored in the repository or a shared folder.
- This schedule is a proposal. No scheduled task was created in this laboratory.

## Scope of recovery

| Resource | Needed for recovery | Notes |
|---|---|---|
| Database | yes | tables `users`, `requests`, `migrations` hold the data; cache, jobs and sessions tables are empty or temporary |
| Source code | yes | Git revision, restored from the repository |
| Dependencies | yes | `composer.lock`, `package-lock.json` |
| Uploaded files | no | the application has no file upload feature (no upload code, no file inputs, no storage use); nothing else to back up |
| `.env` and `APP_KEY` | yes, privately | the key must be kept the same for the restored application; it is never committed or shown |
