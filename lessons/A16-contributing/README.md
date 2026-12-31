# A16: Contributing to Zephyr

What is on screen in the video is what is here.

## Run it with Docker

This lesson works in Zephyr's own repository, so it has an image of its own: `westwind`, plus the tools that
check a commit, plus two branches of Zephyr as they were on 24 December 2026. Make it from the top of this
repository, after the image `westwind` ([the README at the top](../../README.md) says how):

```bash
docker build -t westwind-a16 lessons/A16-contributing
docker run -it --rm -v .:/work westwind-a16
```

Then, in the container: a copy of the repository that you may change, and what happened to the file since 4.5.0,
on `main` and on the 4.5 branch (nothing there):

```bash
cp -r /opt/zephyrproject/zephyr ~/zephyr && cd ~/zephyr
export ZEPHYR_BASE=$PWD GIT_PAGER=cat
file=soc/espressif/esp32/default_appcpu.ld
git log --format='%h %cs %s' v4.5.0..origin/main -- $file
git log --format='%h %cs %s' v4.5.0..origin/v4.5-branch -- $file
```

The fix, brought to the 4.5 branch with a name that is made up, the checks that Zephyr runs on a commit, and who
looks after the file:

```bash
git config user.name "Ada Example"
git config user.email ada@example.com
git switch -c appcpu-data origin/v4.5-branch
git cherry-pick -x -s b658b1498329
git log -1 --format=%B
./scripts/ci/check_compliance.py -c HEAD~1.. -m Gitlint -m Checkpatch -m GitDiffCheck -o /tmp/checks.xml
./scripts/get_maintainer.py path $file
```

You should see, among other lines:

```text
soc: espressif: load the whole appcpu dram data section
(cherry picked from commit b658b1498329
Signed-off-by: Ada Example <ada@example.com>
Completed Checkpatch
Espressif Platforms
```

All of this stays in the container; nothing is sent to the Zephyr project. `bash lessons/A16-contributing/capture.sh`, on your
computer, does the whole lesson again, with its two programs on an emulated ESP32.

## The files

| Path | What it is |
|------|------------|
| `before/default_appcpu.ld`, `after/default_appcpu.ld` | Zephyr's file (Apache-2.0) on the 4.5 branch, and with the fix |
| `Dockerfile` | the tools and the two branches, as they were on 24 December 2026 |
| `capture.sh` | makes `logs/`, `before/` and `after/` |

| Log | What it is |
|-----|------------|
| `main.log`, `branch.log` | what happened to the file on both branches since 4.5.0 |
| `switch.log`, `pick.log`, `diff.log`, `message.log` | the backport, its change and its message |
| `before-*.log`, `after-*.log` | A13's two programs on both sides of the fix, without A13's own way around |
| `careless.log`, `ours.log` | the checker on a careless commit and on ours |
| `maintainer.log` | who looks after the file |

The fix is commit b658b1498329 by Sylvio Alves (pull request 125550).

**What was not run:** nothing was pushed or sent to the Zephyr project, and
"Ada Example" is made up. The ESP32 is emulated. The checker ran three of its
checks; run without `-m`, one more (Kconfig) complains in this image, about
optional modules that are not installed here, not about the commit.

In the logs the first author's e-mail address is shortened to
`<...@espressif.com>` (`capture.sh` does it); everything else is as printed.
