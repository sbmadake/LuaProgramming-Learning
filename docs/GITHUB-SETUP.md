# Publishing this repository to GitHub (step by step)

## Option A – GitHub website (no git knowledge needed)
1. Unzip `lua-learning.zip`.
2. Go to <https://github.com/new>, name it `lua-learning`, keep it **empty** (no README), click **Create repository**.
3. Click **uploading an existing file**, drag the **contents** of the unzipped folder (including hidden `.github` and `.gitignore`), then **Commit changes**.
   *(The website allows up to 100 files per upload; if you hit the limit, upload in batches or use Option B.)*

## Option B – Git command line (recommended)
```bash
cd lua-learning
git init -b main
git add .
git commit -m "Initial commit: Lua learning path"
git remote add origin https://github.com/<your-username>/lua-learning.git
git push -u origin main
```

## Make it look professional
- **Settings → General**: add a description and topics `lua`, `lua54`, `tutorial`, `learning`, `programming`.
- The **Actions** tab runs `scripts/run-all.sh` on every push – a green tick proves all examples work.
- Tick the progress boxes in `README.md` as you finish lessons and commit: your history becomes your learning diary.
- Replace `<YOUR NAME>` in `LICENSE`.
- Use **Issues** for corrections and **Discussions** for questions.
