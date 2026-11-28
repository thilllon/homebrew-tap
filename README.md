# thilllon/tap

Homebrew formulae and casks by [@thilllon](https://github.com/thilllon).

| Formula | Description |
| ------- | ----------- |
| [`create-dotfiles`](Formula/create-dotfiles.rb) | Collect your dotfiles into a timestamped folder, zip or tar.gz. [Source](https://github.com/thilllon/create-dotfiles) |

| Cask | Description |
| ---- | ----------- |
| [`peekaboo`](Casks/peekaboo.rb) | Ultra-fast image viewer for Apple Silicon Macs, macOS 14 or later. [Source](https://github.com/thilllon/peekaboo) |

## Install

Tap and trust once per machine, then install by name:

```shell
brew tap thilllon/tap
brew trust thilllon/tap
brew install create-dotfiles
```

After that, `brew install create-dotfiles` and `brew upgrade create-dotfiles` work by name.
Homebrew 6 and later load formulae only from taps you trust, which is what `brew trust` is for;
`brew tap` alone is not enough. `brew install thilllon/tap/create-dotfiles` does the same in one
command, trusting just this formula.

Install Peekaboo by its full name:

```shell
brew install --cask thilllon/tap/peekaboo
```

Like `brew install thilllon/tap/create-dotfiles`, this taps `thilllon/tap` if needed and trusts just
this cask. Keep the full name even after `brew trust thilllon/tap`: homebrew/core has an unrelated
`peekaboo` formula, which is what `brew install peekaboo` installs.

If Peekaboo is already in `/Applications`, installed from its disk image, that command stops with
"It seems there is already an App at '/Applications/Peekaboo.app'". Add `--adopt` to have Homebrew
take over that copy as it is:

```shell
brew install --cask --adopt thilllon/tap/peekaboo
```

After that, Peekaboo updates itself, downloading and installing new releases on its own, so
`brew upgrade` leaves it alone. That is why the cask's version starts with the release's build
number, as in `57,20261129-c176bc` (what `brew info` shows): `brew upgrade` compares the app's own
version with that first part, and with a date and commit hash there it could replace a Peekaboo
that updated itself with an older release.

In a `Brewfile` (`brew bundle` adopts an existing copy by itself):

```ruby
tap "thilllon/tap", trusted: true
brew "create-dotfiles"
cask "thilllon/tap/peekaboo"
```

## Use

The formula installs the `create-dotfiles` command:

```shell
create-dotfiles                              # interactive
create-dotfiles --auto                       # no prompts, defaults
create-dotfiles --auto --dry-run             # show the plan, write nothing
create-dotfiles --format zip --encrypt-zip   # password-protected zip
create-dotfiles restore                      # put the newest collection back
create-dotfiles --help                       # every flag and rule
```

The [create-dotfiles README](https://github.com/thilllon/create-dotfiles#readme) has the details;
its `npx create-dotfiles …` examples work the same as `create-dotfiles …` here.

Update (`brew upgrade` alone checks for new versions once a day):

```shell
brew update && brew upgrade create-dotfiles
```

Remove (the second line only if you want the tap gone too):

```shell
brew uninstall create-dotfiles
brew untap thilllon/tap && brew untrust thilllon/tap
```

The cask installs `Peekaboo.app` in `/Applications` and its `peekaboo` command, which opens images
and folders in the app (`peekaboo ~/Pictures`) and prints its version (`peekaboo --version`). The
[Peekaboo README](https://github.com/thilllon/peekaboo#readme) has the rest.

Remove it (`--zap` also moves its settings, caches and saved state to the Trash):

```shell
brew uninstall --cask --zap peekaboo
```

## How updates arrive

`create-dotfiles` is released to npm from its own repository, and npm is the source of truth for
its version. [`bump.yml`](.github/workflows/bump.yml) checks npm every three hours (and on manual
dispatch). When a newer version is out, it:

1. verifies the tarball's npm provenance: it must have been built by
   `thilllon/create-dotfiles/.github/workflows/release.yml` on `main`, and must match its signed
   digest;
2. rewrites `url` and `sha256` in the formula;
3. runs `brew style`, `brew audit --strict --online`, `brew install --build-from-source` and
   `brew test` on macOS and Linux;
4. commits the formula to `main` only if all of that passed.

`peekaboo` is released to GitHub Releases from its own repository, and the `latest.json` of the
latest release is the source of truth for its version, as it is for the app's own updater.
[`bump-peekaboo.yml`](.github/workflows/bump-peekaboo.yml) checks it every three hours (and on
manual dispatch). When a release with a higher build number than the cask's is out, it:

1. verifies the release's disk image on macOS: Gatekeeper must accept the disk image and the app in
   it as notarized, and the app must have a valid Developer ID signature of team `2TVJLWWX33` for
   `com.thilllon.Peekaboo` and be the version and build `latest.json` names;
2. rewrites `version` (build and version) and `sha256` in the cask;
3. runs `brew style`, `brew audit --strict --online`, `brew install --cask`, `peekaboo --version`
   and `brew uninstall --cask --zap` on macOS;
4. commits the cask to `main` only if all of that passed.

GitHub disables scheduled workflows in a public repository after 60 days without activity. Bump
commits count as activity, so this only happens after a long gap between releases, and
create-dotfiles' release workflow checks `bump.yml` after every release. If it is not active, the
release run fails and opens an issue in create-dotfiles that mentions the owner. Nothing checks
`bump-peekaboo.yml` that way. To recover (likewise for `bump-peekaboo.yml`):

```shell
gh workflow enable bump.yml -R thilllon/homebrew-tap
gh workflow run bump.yml -R thilllon/homebrew-tap
```

Nothing needs a token beyond each workflow's own `GITHUB_TOKEN`.

There are no bottles, so `brew install` builds formulae from source. For `create-dotfiles` that is
one `npm install` of a package with no runtime dependencies, and it takes seconds. Like any source
build, it needs the developer tools Homebrew already asks for: the Command Line Tools on macOS, or
a compiler toolchain on Linux (`build-essential` or equivalent).

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
