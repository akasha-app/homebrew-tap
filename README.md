# akasha-app/homebrew-tap

The Homebrew tap of [Akasha](https://github.com/akasha-app/akasha) and its
components.

```sh
brew trust akasha-app/tap
brew install akasha-app/tap/akasha
```

This installs Akasha with Cortex and Archive, and bubblewrap on Linux. Gate is
built into Akasha. Homebrew loads the components only from a trusted tap. To
leave one out, name it, as in `--without-akasha-archive`. Each can also be
installed alone:

| Install | What it is |
| --- | --- |
| `brew install akasha-app/tap/akasha-cortex` | [Cortex](https://github.com/akasha-app/akasha-cortex), the memory |
| `brew install akasha-app/tap/akasha-archive` | [Archive](https://github.com/akasha-app/akasha-archive), which keeps finished writing |
| `brew install akasha-app/tap/akasha-gate` | [Gate](https://github.com/akasha-app/akasha-gate), the way to the outside, for use without Akasha |

They run on macOS with Apple silicon, and on Linux on x86_64 or ARM64 with
glibc 2.39 or later, such as Ubuntu 24.04.

Everything here is experimental, so the formulas follow pre-releases too. Only
a version with a suffix, such as `v0.5.0-rc.1`, does not come here.

## How a formula is updated

The release workflow of each project attaches its archives and then dispatches
to `.github/workflows/update.yml`, naming the formula, the tag and the
checksum of each archive. To repeat a dispatch that failed, rerun the failed
job of that release, or give the workflow the same values by hand:

```sh
gh workflow run update.yml --repo akasha-app/homebrew-tap \
  -f formula=akasha-cortex -f version=v0.5.0 \
  -f sha256="aarch64-apple-darwin=… x86_64-unknown-linux-gnu=… aarch64-unknown-linux-gnu=…"
```

The dispatch needs the organization secret `HOMEBREW_TAP_DISPATCH_TOKEN`, a
fine-grained token with read and write access to the contents of this
repository alone.
