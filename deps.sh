#!/bin/bash
# sync.sh
git fetch upstream
git merge upstream/master
mv vendor deps 2>/dev/null
find . -type f \( -name "*.cpp" -o -name "*.h" -o -name "*.hpp" \) -exec sed -i 's/"vendor\//"deps\//g' {} +
git add .
git commit -m "chore: sync with upstream and rename vendor to deps"
