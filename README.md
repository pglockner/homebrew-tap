# pglockner's Homebrew tap

A tap is a list of extra programs that [Homebrew](https://brew.sh) can install.
This one holds my command-line tools, for macOS and Linux.

| Tool | What it does | Install |
| --- | --- | --- |
| [plim](https://github.com/pglockner/plim) | Plays audio files in the terminal | `brew install pglockner/tap/plim` |

Later, `brew upgrade` updates it along with everything else Homebrew installed.

For what plim needs on Linux, see the prebuilt binaries in plim's own
[Installation section](https://github.com/pglockner/plim#installation).

## How updates arrive

Once a day, the [Update plim](.github/workflows/update-plim.yml) job looks for
a new plim release. If there is one, the job puts the new version and checksums
in a pull request, tests it, and merges it when the tests pass. If they fail,
the pull request stays open and the job tries again the next day.

To update right away, press "Run workflow" on the
[job's page](https://github.com/pglockner/homebrew-tap/actions/workflows/update-plim.yml).
GitHub turns off daily jobs in a repo with no activity for 60 days; the same
page has the button to turn it back on.

To change the version by hand, run `scripts/update-plim.sh 0.5.0` and open a
pull request.

## Adding a formula

1. Copy `Formula/plim.rb` to `Formula/<name>.rb` and change the details.
2. Add the tool to the table above.
3. Open a pull request. CI checks, installs and tests every formula.
4. For daily updates, copy `scripts/update-plim.sh` and
   `.github/workflows/update-plim.yml` and change the names.

## License

[MIT](LICENSE), like plim.
