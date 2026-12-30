```bash
#!/bin/bash

echo "======================================"
echo "       DAY 3: GIT FUNDAMENTALS"
echo "======================================"

# 1. GIT VERSION
echo -e "\n1. Git Version"
git --version

# 2. GIT CONFIGURATION
echo -e "\n2. Git Username"
git config --global user.name

echo -e "\nGit Email"
git config --global user.email

# 3. INITIALIZE REPOSITORY
echo -e "\n3. Initialize Git Repository"
mkdir -p git-practice
cd git-practice
git init

# 4. CREATE FILES
echo -e "\n4. Create README File"
echo "Learning Git - Day 3" > README.md
cat README.md

# 5. CHECK STATUS
echo -e "\n5. Git Status"
git status

# 6. STAGING AREA
echo -e "\n6. Add File to Staging Area"
git add README.md

echo -e "\nCheck Staging Status"
git status

# 7. COMMIT CHANGES
echo -e "\n7. Commit Changes"
git commit -m "Day 3: Learn Git fundamentals"

# 8. COMMIT HISTORY
echo -e "\n8. Git Commit History"
git log

echo -e "\nShort Commit History"
git log --oneline

# 9. CHECK DIFFERENCES
echo -e "\n9. Git Diff"
git diff

# 10. MODIFY FILE
echo -e "\n10. Modify README"
echo "Git is essential for DevOps." >> README.md

echo -e "\nCheck Modified File"
git status

echo -e "\nView Changes"
git diff

# 11. STAGE AND COMMIT MODIFICATION
echo -e "\n11. Stage Modified File"
git add README.md

echo -e "\nCommit Modified File"
git commit -m "Update README with DevOps information"

# 12. VIEW REMOTE REPOSITORIES
echo -e "\n12. Remote Repository Information"
git remote -v

# 13. BRANCHING
echo -e "\n13. Current Branch"
git branch

echo -e "\nCreate Feature Branch"
git branch feature-demo

echo -e "\nSwitch to Feature Branch"
git switch feature-demo

echo -e "\nCurrent Branch After Switching"
git branch

echo -e "\nSwitch Back to Main"
git switch main

echo -e "\n======================================"
echo "       DAY 3 COMPLETED"
echo "======================================"

# ADDITIONAL COMMANDS FOR MANUAL PRACTICE
# git clone <repository_url>
# git remote add origin <repository_url>
# git push -u origin main
# git pull origin main
# git branch -d feature-demo
```