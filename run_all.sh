#!/bin/bash
# Run from inside your cloned DeveloperPortfolio repo, after editing placeholders.
set -e
USERNAME="YOUR_USERNAME"
chmod +x ShellScripts/*.sh Linux/gen_profile.sh
git add .gitignore && git commit -m "chore: add gitignore"
./Linux/gen_profile.sh
git add Linux/ && git commit -m "docs: add system profile and Linux command outputs"
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
git add ShellScripts/sysinfo.sh ShellScripts/sysinfo_output.txt && git commit -m "feat: add sysinfo script and output"
./ShellScripts/backup.sh ~/DeveloperPortfolio
git add ShellScripts/backup.sh && git commit -m "feat: add backup script"
curl -s https://api.github.com/users/$USERNAME > API/github_profile.json
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
curl -s https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
cat API/sample_posts.json | jq length
git add API/ && git commit -m "data: add GitHub and JSONPlaceholder API responses and summary"
git add Portfolio/learning_roadmap.md && git commit -m "docs: add personalised learning roadmap"
git add index.html && git commit -m "feat: add GitHub Pages portfolio website"
git add README.md && git commit -m "docs: add project README"
git push origin main
git log --oneline
