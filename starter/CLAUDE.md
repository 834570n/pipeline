## How a change ships

- Never push to `main`. Work on a branch and open a pull request.
- Before pushing, bring the branch up to date with `main` and run `bash -ex .github/checks.sh`. Push once, when it passes: every failed run sends an email, and private projects pay for each minute.
- A fix comes with a test that would have caught the problem, where that is reasonable.
- Merge only when the checks are green. Never skip or weaken a check to get there.
- After the merge, look at the Pipeline run on `main`. If it fails, fix or revert at once.
- `.github/checks.sh` lists what must pass. The pipeline is https://github.com/834570n/pipeline.
