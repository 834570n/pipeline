# Pipeline

One pipeline for every project. Each project keeps two small files; everything else lives here, so an improvement here reaches all of them.

## What happens to a change

1. **Branch.** Work never goes straight into `main`.
2. **Pull request.** GitHub looks for saved passwords and keys, broken workflow files and, as a warning, packages with serious security holes. Then it runs the project's own checks.
3. **Merge**, once the checks are green.
4. **Live.** For a website on GitHub Pages: it is built, published, and the live address is checked for the new version.
5. **Undo**, if something is wrong: see below.

The checks are not repeated after the merge when the pull request already tested exactly the same files. For that, bring the branch up to date with `main` before its last check.

## Making a change yourself

```
git switch main && git pull
git switch -c fix-the-thing          # a branch, with any name
# ...edit...
bash -ex .github/checks.sh           # the same checks GitHub will run; fix what fails
git add -A && git commit -m "Fix the thing"
git push -u origin fix-the-thing
```

GitHub prints a link after the push. Open it, press **Create pull request**, wait for the green tick, press **Merge**. That is all: the rest happens by itself.

On Windows, run the checks line in **Git Bash**, which comes with Git.

- **Red cross?** Click **Details** next to it. The last lines say which command failed. Fix it, commit and push again: the pull request updates itself.
- **Tiny edit without any setup?** Open the file on GitHub, press the pencil, and choose **Create a new branch and start a pull request** when saving.
- **Undo a release:** open the merged pull request, press **Revert**, and merge the pull request that this creates. To put an older website version back at once, open its run under **Actions > Pipeline** and choose **Re-run all jobs** (possible for 30 days).

## Adding a project

Works the same with or without Claude.

1. Copy the `.github` folder from [`starter`](starter) into the project.
2. In `.github/checks.sh`, list the commands that must pass, one per line.
3. In `.github/workflows/pipeline.yml`, set what the project uses and delete the lines it does not need.
4. A website? The repository must be public, with **Settings > Pages > Source** on **GitHub Actions**. Otherwise delete the `publish` part.
5. Paste [`starter/CLAUDE.md`](starter/CLAUDE.md) into the project's own `CLAUDE.md`, so that every Claude session follows the same steps.
6. Open a pull request with these files. Its own checks are the test.

No tests yet? Start with one line that builds or starts the project. That already catches a change that breaks it.

| Setting for `check.yml` | Meaning |
| --- | --- |
| `node: '24'` | Install Node and the packages in `package-lock.json` |
| `python: '3.13'` | Install Python and, if there is one, `requirements.txt` |
| `browsers: chromium webkit` | Install these for Playwright tests |
| `folder: app` | The project is in a folder of the repository |
| `script: .github/quick.sh` | Run another list of checks |
| `timeout: 10` | Stop a stuck run after this many minutes (25 if not set) |

Settings for `pages.yml`: `node`, `build` (`npm run build`), `output` (`dist`).

## Private projects cost minutes

Public repositories run free. All private ones together get 2,000 minutes a month on GitHub's free plan, and GitHub cannot stop a merge with failing checks there: wait for the green tick yourself.

Once the free minutes are used up, GitHub starts nothing for private projects until the next billing month, and each try shows as a failure after a few seconds. **Billing & plans** in your GitHub settings shows what is left. Until then, run the checks on your own computer or let Claude run them.

For a private project with slow tests, let `checks.sh` run the quick ones, and run all of them on your own computer or in Claude's before pushing.

## A false alarm about a secret

End the line with a comment that says `gitleaks:allow`. If it is a real key: replace it with a new one first, because the old one stays in the history.

## Changing this pipeline

Same steps: branch, pull request, green tick, merge. Its own check runs it on the small project in `test-project`. Every project uses `main`, so a merge here counts for all of them at once.
