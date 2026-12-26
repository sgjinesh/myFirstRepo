
#!/bin/bash

set -e

# Get current Git branch
BRANCH=$(git branch --show-current)

echo "=================================="
echo "Starting 20 feature commits"
echo "Current branch: $BRANCH"
echo "=================================="

# Verify Git repository
git rev-parse --is-inside-work-tree > /dev/null

# Check remote
git remote get-url origin > /dev/null

# Check whether any target files already exist
for i in {1..20}
do
    FILE="file${i}.txt"

    if [ -e "$FILE" ]; then
        echo "ERROR: $FILE already exists."
        echo "No features have been created."
        exit 1
    fi
done

# Create 20 files, one commit per file
for i in {1..20}
do
    FILE="file${i}.txt"

    echo "Creating $FILE..."

    # Create file with feature content
    echo "This is feature $i." > "$FILE"

    # Add file to Git staging
    git add -- "$FILE"

    # Commit individual feature
    git commit -m "feat: this is feature $i for $FILE"

    echo "Successfully committed $FILE"
    echo "----------------------------------"
done

# Push all commits to remote branch
echo "Pushing all commits to GitHub..."

git push -u origin "$BRANCH"

echo "=================================="
echo "SUCCESS: All 20 features committed and pushed!"
echo "Branch: $BRANCH"
echo "=================================="
