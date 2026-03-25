# Help & FAQ (static site)

Single-page Help & FAQ for Final Round AI, ready for **GitHub Pages**.

## One-time setup (run in Terminal on your Mac)

From this folder:

```bash
cd ~/final-round-ai-faq
chmod +x setup-git.sh
./setup-git.sh
```

Or manually:

```bash
git init -b main
git add index.html README.md
git commit -m "Add Help & FAQ page for GitHub Pages"
```

## Create the GitHub repo and publish

1. Create a **new empty repository** on GitHub: [github.com/new](https://github.com/new)  
   - Do **not** add a README, `.gitignore`, or license (this project already has commits).

2. Connect and push (replace `YOUR_USER` and `YOUR_REPO`):

   ```bash
   git remote add origin https://github.com/YOUR_USER/YOUR_REPO.git
   git push -u origin main
   ```

3. Turn on **GitHub Pages**  
   - Repo → **Settings** → **Pages**  
   - **Build and deployment** → **Source**: *Deploy from a branch*  
   - **Branch**: `main`, folder **`/` (root)** → **Save**

4. After a minute or two, the site is live at:

   **`https://YOUR_USER.github.io/YOUR_REPO/`**

   (`index.html` is served as the homepage.)

## Update the page later

Edit `index.html` (or copy from `~/faq.html`), then:

```bash
git add index.html
git commit -m "Update FAQ"
git push
```
