# Git mini-project · Test the disk warning boundary

**In progress** · [Git lessons 42–66](Course.md) · [Monitor](../Projects/server-health/README.md) · [SRE scenario 3](../SRE/docs/SRE-Real-World-Scenarios.md)

Your task is to add a test for an existing rule. The six-check monitor warns at **80% or more**. Its current test uses 42%, so a change from `-ge` to `-gt` could slip through unnoticed. Keep the monitor unchanged.

## 1. Establish a baseline

Use Bash on Ubuntu or WSL. For a fresh copy, run these commands in a folder that has no `DevOps` subfolder.

~~~bash
git clone https://github.com/hemavardhan-midhtech/DevOps.git
cd DevOps
~~~

If you already have a checkout, start at its root. Run `git status -sb` first. Save any existing work before switching branches.

~~~bash
git switch main
git pull --ff-only origin main
git switch -c test/disk-warning-boundary
bash Projects/server-health/test.sh
~~~

Look for `All scenarios passed`. If the branch already exists, resume it with `git switch test/disk-warning-boundary`. Record the baseline before editing.

## 2. Add three cases

Open `Projects/server-health/test.sh`. Insert this block **immediately after** the existing `cmp config.txt backups/config_*.txt` line and before the sample error is added. The comparison expects just one backup, so keep it above the new checks.

~~~bash
for usage in 79 80 81; do
  stub df "echo Filesystem; echo 'root 100 $usage $((100-usage)) $usage% /'"
  echo "Testing disk usage $usage%"
  if [ "$usage" -lt 80 ]; then
    check 0 6 0 0
  else
    check 1 5 1 0
  fi
done
# Restore the original reading for the log and backup scenarios.
stub df 'echo Filesystem; echo "root 100 42 58 42% /"'
~~~

The four arguments are expected exit code, healthy count, warning count and failure count. The stub reports simulated usage inside the test directory. It consumes no extra disk space to reach the threshold.

## 3. Verify and commit

~~~bash
bash -n Projects/server-health/test.sh
bash Projects/server-health/test.sh
git diff -- Projects/server-health/test.sh
~~~

Expect six healthy checks at 79% and one warning at both 80% and 81%. The original log and backup cases should still pass. Stop if any check fails.

~~~bash
git add Projects/server-health/test.sh
git diff --cached --stat
git diff --cached
git commit -m "Test disk warnings at 79, 80 and 81 percent"
git log -1 --oneline
git push -u origin test/disk-warning-boundary
~~~

## 4. Review the pull request

On GitHub open a pull request from `test/disk-warning-boundary` into `main`. Include the rule, expected results and observed test output. Verify that only the test file changed. After review and merge, update the local main branch with `git switch main` followed by `git pull --ff-only origin main`.

## 5. Rehearse a conflict, tag and revert locally

Use a disposable repo so the practice history stays separate from the portfolio. Run the following blocks in the same terminal. Git needs your usual author identity configured.

~~~bash
practice=$(mktemp -d)
git init -b main "$practice"
cd "$practice"
echo 'Disk policy pending' > policy.txt
git add policy.txt
git commit -m "Start policy exercise"
git switch -c proposal
echo 'Warn above 80%' > policy.txt
git commit -am "Propose exclusive threshold"
git switch main
echo 'Warn at 80% or higher' > policy.txt
git commit -am "Record inclusive threshold"
git merge proposal
~~~

A conflict in `policy.txt` is expected. Inspect `git status` and `cat policy.txt`. Both branches edited the same line. Keep the inclusive rule because the lab warns at 80%.

~~~bash
echo 'Warn at 80% or higher' > policy.txt
git add policy.txt
git commit -m "Resolve conflict using the tested threshold"
git tag -a lab-v1 -m "Verified policy"
echo 'Warn at 90%' > policy.txt
git commit -am "Simulate an incorrect policy change"
git revert --no-edit HEAD
git diff lab-v1 HEAD -- policy.txt
git log --graph --oneline --all
cd -
~~~

The final diff should be empty. The history should show both the mistake and its reversal. The tag stays in the disposable repo.

## Evidence to keep

- [ ] Baseline and three boundary results
- [ ] Feature commit and pull request link
- [ ] Review outcome and merged commit
- [ ] Local conflict explanation, tag and revert result

Add the evidence to the [daily log](../DAILY.md) as each step is completed.
