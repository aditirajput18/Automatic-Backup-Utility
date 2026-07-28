# Changelog

All notable changes to this project will be documented in this file.

The format follows the principles of [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project follows [Semantic Versioning](https://semver.org/).

---

## [1.0.0] - 2026-07-28

### Added

- Initial release of Automatic Backup Utility.
- Configurable backup settings using `backup.conf`.
- Automated directory backup using Bash.
- Compression using `tar.gz`.
- Timestamped backup filenames.
- Backup retention policy with automatic cleanup.
- Logging module with separate backup and error logs.
- Restore functionality.
- Optional SSH/SCP remote backup support.
- Cron job templates for hourly, daily, weekly and monthly backups.
- Integration tests for backup and restore modules.
- Project documentation.
- GitHub-ready project structure.

### Security

- Uses SSH key authentication for remote backups.
- Validates source directory before creating backups.
- Verifies backup archive after creation.

---

## [Unreleased]

### Planned

- Email notifications after backup completion.
- Encrypted backups using GPG.
- Incremental backup support.
- Backup integrity verification using SHA-256.
- Backup scheduling through a configuration file.
- Docker container support.
- Automatic backup restoration verification.
- GitHub Actions CI pipeline.
- ShellCheck integration.
- Unit test coverage improvements.

---

## Version History

| Version | Release Date | Description |
|---------|--------------|-------------|
| 1.0.0 | 28 Jul 2026 | Initial stable release |