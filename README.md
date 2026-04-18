# binglanli.github.io

Personal website for Binglan Li, Ph.D. — Computational Biologist specializing in ML/AI for drug discovery and precision medicine.

Built with [Hugo](https://gohugo.io/) and the [hugo-profile](https://github.com/gurusabarish/hugo-profile) theme, deployed via GitHub Pages.

## Quick Start

```bash
# Install Hugo (macOS)
brew install hugo

# Clone with theme submodule
git clone --recursive https://github.com/BinglanLi/binglanli.github.io.git
cd binglanli.github.io

# Local preview
hugo server -D
# → Open http://localhost:1313

# Create a new blog post
hugo new posts/my-new-post.md
```

## Deployment

Automatic via GitHub Actions — push to `main` and the site rebuilds and deploys to GitHub Pages.

## Structure

```
content/
├── about/index.md          # Background story
├── projects/               # Project showcase pages
├── posts/                  # Blog posts
└── publications/index.md   # Selected publications
```

## Adding Content

**New blog post:**
```bash
hugo new posts/title-of-post.md
# Edit the file, then push
```

**New project:**
```bash
# Create content/projects/project-name.md following the existing template
```
