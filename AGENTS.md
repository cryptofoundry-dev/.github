# AI Agent Operating Manual

Everything in this repository is public and applies to every repository in the organization. Members also follow the private `handbook`.

- Write the name as **cryptofoundry**, all lowercase; the GitHub login is `cryptofoundry-dev`
- Keep service names and descriptions in `profile/README.md` consistent with [adamant.business](https://adamant.business)
- Publish no client names, private repository contents, unannounced plans, or secrets
- Make no profit promises and no absolute security claims
- Use only labels that exist in `labels.json` in issue forms
- Validate before opening a pull request:

```bash
python3 -m json.tool labels.json > /dev/null
./scripts/sync-labels.sh --dry-run
npx --yes markdownlint-cli2@0.24.2 "**/*.md"
```

The default branch is `master`, and pull requests target it.
