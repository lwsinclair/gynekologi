# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
contains a SAS test we generated from code in this repository. The goal is
to verify that Jenner — a SAS-compatible data-step engine — produces the
same numeric results as your SAS installation on code that looks like
yours.

## What's in here

```
jenner-check/
├── README.md                    # this file
├── run_jenner.sh                # mac/linux runner (curl)
├── run_jenner.bat               # windows runner
├── run_jenner.sas               # base-SAS runner (%include)
├── t001_…/
│   ├── script.sas               # the SAS script under test
│   ├── autoexec.sas             # setup + sample data for this bundle
│   ├── input/                   # data the script reads (if any)
│   ├── expected.json            # the fields we pin on a passing run
│   ├── expected/                # human-readable snapshot (log / output / files)
│   └── meta.json                # source file + provenance
└── t002_…/
    └── …
```

## How to run it

The runners submit each bundle to the hosted Jenner API at
`api.jenneranalytics.com` and print the result — no local install needed.

From inside `jenner-check/`:

```bash
./run_jenner.sh --all        # run every bundle
./run_jenner.sh t001_utvalg_prolaps   # run just one
```

On Windows use `run_jenner.bat`; from base SAS, `%include 'run_jenner.sas';`.

Each run reports `status`, `exit_code`, and the captured log for the
bundle. The values we recorded on our side are in each bundle's
`expected.json` and `expected/` snapshot, so you can compare directly.

That's the whole ask. You don't need to merge anything else. If the
results make you want us to fix something, reply to the PR and we will.

## Optional: Jenner Compatible badge

If you'd like to display Jenner compatibility on your README, paste the
markdown below. It's entirely optional — merging this PR is not a
commitment to display anything.

```markdown
[![Jenner Compatible](https://jenneranalytics.com/badges/jenner-compatible.svg)](https://jenneranalytics.com)
```

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`. We'll record
your repo as "do-not-contact" and stop automated PRs.

## About this project

Jenner is an open-source SAS-compatible engine with permissive licensing.
Full context is at [jenneranalytics.com](https://jenneranalytics.com). The
test generator that produced this PR is part of
[jenner-check](https://jenneranalytics.com/jenner-check).
