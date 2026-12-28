
#!/bin/bash

# Day 1: Linux Fundamentals

# 1. Navigation Commands
pwd
ls
ls -la
cd ~

# 2. File and Directory Management
mkdir linux-practice
touch file1.txt file2.txt
cp file1.txt copy.txt
mv file2.txt renamed.txt

# 3. File Viewing Commands
echo "Learning Linux commands" > file1.txt
cat file1.txt
head file1.txt
tail file1.txt

# 4. Searching Commands
grep "Linux" file1.txt
find . -name "*.txt"

# 5. File Permissions
chmod 755 file1.txt
chmod 644 file1.txt
ls -l file1.txt

# 6. User and System Information
whoami
date
df -h
free -h
ps
top

# 7. Cleanup Commands (examples)
# rm file1.txt
# rmdir empty-directory
