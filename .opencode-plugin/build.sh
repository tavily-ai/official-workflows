#!/usr/bin/env bash
# Copy the repo's skills and license into the package before testing or publishing.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf skills
cp -R ../skills skills
cp ../LICENSE LICENSE
