#!/usr/bin/env bash
set -euo pipefail

ORG="${GITHUB_ORG:-UTNeuroCafe}"
REPO="Brain-Dynamics-From-Neural-Signals-to-Computational-Models"
BRANCH="${GIT_BRANCH:-main}"
COMMIT_MESSAGE="${1:-Initialize NeuroCafe course repository structure}"

command -v git >/dev/null 2>&1 || { echo "git نصب نیست." >&2; exit 1; }
command -v gh  >/dev/null 2>&1 || { echo "GitHub CLI (gh) نصب نیست." >&2; exit 1; }

gh auth status >/dev/null 2>&1 || {
  echo "ابتدا با دستور gh auth login وارد GitHub شوید." >&2
  exit 1
}

if ! git config user.name >/dev/null || ! git config user.email >/dev/null; then
  echo "نام/ایمیل git تنظیم نشده است. مثال:" >&2
  echo '  git config --global user.name "Your Name"' >&2
  echo '  git config --global user.email "you@example.com"' >&2
  exit 1
fi

if [[ ! -d .git ]]; then
  git init
fi

git checkout -B "$BRANCH"
git add README.md prerequisites exercises presentations .gitignore push_to_github.sh

if ! git diff --cached --quiet; then
  git commit -m "$COMMIT_MESSAGE"
else
  echo "تغییر جدیدی برای commit وجود ندارد."
fi

# اگر repo وجود نداشته باشد، آن را می‌سازد؛ اگر وجود داشته باشد، remote را تنظیم می‌کند.
if ! gh repo view "$ORG/$REPO" >/dev/null 2>&1; then
  gh repo create "$ORG/$REPO" --public --source=. --remote=origin
else
  git remote remove origin >/dev/null 2>&1 || true
  git remote add origin "https://github.com/$ORG/$REPO.git"
fi

git push -u origin "$BRANCH"
echo "Pushed: https://github.com/$ORG/$REPO"
