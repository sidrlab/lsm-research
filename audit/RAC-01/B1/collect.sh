#!/usr/bin/env bash
# Передать новый внешний каталог для локальной копии ответов.
set -euo pipefail
umask 077
mkdir "$1"
cd "$1"
repo=repos/sidrlab/lsm-research
git ls-remote https://github.com/sidrlab/lsm-research.git > remote
gh api --paginate "$repo/actions/runs?per_page=100" --jq '.workflow_runs[]|[.id,.head_sha,.name,.status,.conclusion,.run_attempt]|@tsv' > runs
gh api --paginate "$repo/actions/artifacts?per_page=100" --jq '.artifacts[]|[.id,.workflow_run.id,.workflow_run.head_sha,.name,.digest,.expired,.expires_at]|@tsv' > artifacts
for endpoint in pulls/1 pulls/1/reviews pulls/1/comments issues/1/comments releases; do
  gh api --paginate "$repo/$endpoint" > "api-${endpoint//\//-}.json"
done
for id in 15909081712 15383143304 15573769996 15782448987 15572319403 15794195484; do
  gh api "$repo/actions/artifacts/$id/zip" > "$id.zip"
done
