# iga-remote-desktop-panoply

Panoply 5.10 via Remote Desktop, built on
[iga-remote-desktop](https://github.com/EOEPCA/iga-remote-desktop).

The image runs as `jovyan`, UID 1001 / GID 100, inherited from
`iga-remote-desktop` 1.4.0 or later. The build fails on a base image with a
different UID. Run the containers as UID 1001.

## For maintainers

### Panoply version

To update the Panoply version, set `PANOPLY_VERSION` in the Dockerfile.

See https://www.giss.nasa.gov/tools/panoply/download/ for the version number.
The page publishes only the current version, so a build with an older
version fails.

### Container versioning

Update the `release.yaml` file to bump the container version.

## Container Image Strategy & Availability

This project publishes container images to GitHub Container Registry (GHCR) following a clear and deterministic tagging strategy aligned with the Git branching and release model.

### Image Registry

Images are published to:

```
ghcr.io/<repository-owner>/iga-remote-desktop-panoply
```

The registry owner corresponds to the GitHub repository owner (user or organization).

Images are built using Kaniko and pushed using OCI-compliant tooling.

### Tagging Strategy

The image tag is derived automatically from the Git reference that triggered the build:


| Git reference    | Image tag    | Purpose                            |
| ---------------- | ------------ | ---------------------------------- |
| Pull request     | none         | Build and scan only, no push       |
| `develop` branch | `latest-dev` | Development and integration builds |
| `main` branch    | `latest`     | Stable branch builds               |
| Git tag `vX.Y.Z` | `X.Y.Z`      | Immutable release builds           |

## Panoply versions vs container tags

| Image tag    | Panoply version |
| ------------ | --------------- |
|    1.0.0     |    5.10.5       |
|    0.1.0     |    5.8.0        |
