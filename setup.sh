#!/bin/bash
# Setup script for binglanli.github.io
# Run this once after cloning to set up the Hugo theme

set -e

echo "=== Setting up binglanli.github.io ==="

# Check Hugo is installed
if ! command -v hugo &> /dev/null; then
    echo "Hugo is not installed. Install it with:"
    echo "  brew install hugo    (macOS)"
    echo "  or see https://gohugo.io/installation/"
    exit 1
fi

echo "Hugo version: $(hugo version)"

# Add hugo-profile theme as a git submodule
if [ ! -d "themes/hugo-profile" ]; then
    echo "Adding hugo-profile theme as git submodule..."
    git submodule add https://github.com/gurusabarish/hugo-profile.git themes/hugo-profile
else
    echo "Theme already exists, updating..."
    git submodule update --init --recursive
fi

# Create placeholder images directory
mkdir -p static/images/projects

echo ""
echo "=== Setup complete! ==="
echo ""
echo "Next steps:"
echo "  1. Add your headshot as static/images/headshot.jpg"
echo "  2. Add project images in static/images/projects/"
echo "  3. Add your resume as static/resume.pdf"
echo "  4. Preview locally: hugo server -D"
echo "  5. Open http://localhost:1313"
echo ""
echo "To deploy:"
echo "  git add . && git commit -m 'initial site' && git push"
echo "  (GitHub Actions will build and deploy automatically)"
