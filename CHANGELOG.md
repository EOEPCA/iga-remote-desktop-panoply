# Changelog

All notable changes to this project are documented in this file.

## [Unreleased]

## [1.0.0] - 2026-12-21

### Changed

- **Breaking:** inherit `jovyan` as UID 1001 (GID 100 unchanged) from
  `iga-remote-desktop`: build on `iga-remote-desktop:1.4.0`, its first release
  with UID 1001. Run the main and init containers as UID 1001; workspaces
  written as UID 1000 must be chowned to 1001.
- Fail the build if the base image does not resolve UID 1001 to `jovyan` with
  GID 100.
- Update Panoply from 5.8.0 to 5.10.5. The download page publishes only the
  current version, so the previous pin (5.10.0) could no longer be built.
  Fail the download on HTTP errors and retry it on timeouts.
- Build images with the GitHub Actions workflow that publishes `latest-dev`,
  `latest` and release tags, versioned by `release.yaml`. Pull requests to
  `develop` and `main` are built and scanned without pushing an image.

### Added

- Nextcloud Desktop CLI, inherited from `iga-remote-desktop`.

## [0.1.0] - 2025-11-18

### Added

- Initial Panoply 5.8.0 remote-desktop image, built on
  `iga-remote-desktop` 1.1.2.
