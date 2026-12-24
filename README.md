# docker-radarr

Builds a [Radarr](https://github.com/Radarr/Radarr) container image from the `build` branch of [bakerboy448/Radarr](https://github.com/bakerboy448/Radarr) and publishes it to `ghcr.io/bakerboy448/radarr` for `linux/amd64` and `linux/arm64`. Derived from [mynameisbogdan/docker-radarr](https://github.com/mynameisbogdan/docker-radarr).

This is a personal build with changes that are not in upstream Radarr. Do not report problems with it to the Radarr project.

## Usage

```bash
docker run -d --name radarr \
  --user 1000:1000 \
  -e UMASK=022 \
  -e TZ=Etc/UTC \
  -p 7878:7878 \
  -v /path/to/config:/config \
  ghcr.io/bakerboy448/radarr:nightly
```

The image runs as `nobody:nogroup` unless you set `--user`. It does not read `PUID` or `PGID`. `UMASK` defaults to `022`. Radarr's own updater is removed, so update by pulling a new image.

| Tag | Contents |
| --- | --- |
| `nightly` | Latest build of the `build` branch |
| `nightly-<version>` | One build, by Radarr version |
| `branch-<name>` | Manual build of another branch |

Version tags older than a week are pruned weekly; the most recent ones are kept.

## Builds

- `build.yml` runs weekly, on changes to the `Dockerfile`, `build.yml`, or `root/`, and by hand with a branch name. `build_scheduler.yml` also starts a build when Radarr publishes a new `nightly` version.
- The version number comes from the upstream `nightly` release feed; the code comes from the fork's branch.
- A build fails if the branch adds a database migration that `Radarr/Radarr` `develop` does not have.
- `versions.yml` writes the packages in the image to `package_versions.txt` after each successful build.
- `trivy.yml` scans the image weekly.
