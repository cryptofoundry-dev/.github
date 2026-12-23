# .github: organization-wide GitHub defaults

Public defaults for every repository in [cryptofoundry-dev](https://github.com/cryptofoundry-dev). A repository that has its own version of a file uses that one instead.

| Path | Purpose |
| --- | --- |
| [profile/README.md](profile/README.md) | The organization's public page |
| [.github/ISSUE_TEMPLATE/](.github/ISSUE_TEMPLATE) | Issue forms: bug, feature request, task, release |
| [PULL_REQUEST_TEMPLATE.md](PULL_REQUEST_TEMPLATE.md) | Default pull request description |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Titles, commits, branches |
| [SECURITY.md](SECURITY.md) | How to report a vulnerability |
| [labels.json](labels.json) | Names, colors, and descriptions of issue labels |

## Labels

`labels.json` is the source of truth. After changing it, preview the sync and then apply it:

```bash
./scripts/sync-labels.sh --dry-run
./scripts/sync-labels.sh
```

The script uses your `gh` login, covers every active repository in the organization, and creates or updates labels. It never deletes one, so a label removed from the file must be deleted by hand.

To sync a single repository, pass its name: `./scripts/sync-labels.sh handbook`.
