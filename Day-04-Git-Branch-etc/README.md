# Day 4: Git Branching, Merging and Merge Conflicts

## 1. Introduction to Git Branching

Git Branching is a feature of Git that allows developers to work on different features, bug fixes, or improvements independently without affecting the main codebase.

A branch represents an independent line of development. Developers can create multiple branches and work on them simultaneously.

For example, consider an E-Commerce application. Different developers may work on:

- Login functionality
- Payment integration
- Shopping cart
- Product management

Instead of modifying the main branch directly, developers create separate branches for each feature.

Once the development is completed and tested, the changes can be merged into the main branch.

### Benefits of Git Branching

- Allows parallel development.
- Keeps the main branch stable.
- Supports independent feature development.
- Makes collaboration easier.
- Helps isolate bug fixes.
- Allows changes to be tested before integration.

---

## 2. Understanding Git Branches

A Git branch is essentially a movable pointer to a commit.

When a new commit is created, the current branch pointer moves forward to that commit.

Git also maintains a special pointer called `HEAD`, which indicates the currently checked-out branch or commit.

### Example

Suppose a repository has the following commit history:

```text
A --- B --- C  (main)
```

Here:

- A, B, and C represent commits.
- `main` points to commit C.
- HEAD points to the currently checked-out branch.

When we create a new branch called `feature-login`:

```text
A --- B --- C  (main)
              |
              └── feature-login
```

Both branches initially point to the same commit.

When we switch to `feature-login` and create a new commit:

```text
A --- B --- C  (main)
              \
               D  (feature-login)
```

Now the feature branch contains an additional commit, while the main branch remains unchanged.

### Important Concept: HEAD

HEAD is a pointer that tells Git which branch or commit is currently checked out.

To check the current branch:

```bash
git branch
```

To see the HEAD reference:

```bash
cat .git/HEAD
```

Example output:

```text
ref: refs/heads/feature-login
```

This indicates that the current branch is `feature-login`.

---

## 3. Creating and Managing Branches

Git provides different commands to create, list, rename, and delete branches.

### 3.1 List Branches

```bash
git branch
```

Displays all local branches.

The asterisk (*) indicates the currently active branch.

### 3.2 Create a New Branch

```bash
git branch feature-login
```

Creates a branch named `feature-login`.

This command creates the branch but does not switch to it.

### 3.3 Switch to Another Branch

```bash
git switch feature-login
```

Moves the working directory to the selected branch.

Git updates the working directory to reflect the files and commits associated with that branch.

### 3.4 Create and Switch to a Branch

```bash
git switch -c feature-payment
```

Creates a new branch and immediately switches to it.

This is commonly used when starting a new feature.

### 3.5 Rename a Branch

```bash
git branch -m old-name new-name
```

Renames an existing local branch.

### 3.6 Delete a Branch

```bash
git branch -d feature-login
```

Deletes a branch that has already been merged.

To force-delete an unmerged branch:

```bash
git branch -D feature-login
```

Use force deletion carefully because it can discard unmerged work.

---

## 4. Understanding Git Merging

Git merging is the process of combining changes from one branch into another.

It is commonly used when a developer completes a feature and wants to integrate it into the main branch.

### Example Scenario

Consider an E-Commerce application.

A developer creates a branch called `feature-login` to implement login functionality.

After completing the feature, the developer wants to integrate it into the main branch.

### Merge Workflow

**Step 1: Switch to the main branch**

```bash
git switch main
```

**Step 2: Merge the feature branch**

```bash
git merge feature-login
```

**Step 3: Verify the commit history**

```bash
git log --oneline --graph --all
```

The changes from `feature-login` are now integrated into `main`.

### Important Point

The branch into which changes are merged must be checked out first.

For example, to merge `feature-login` into `main`, switch to `main` and execute the merge command.

---

## 5. Types of Git Merge

Git mainly performs two common types of merges.

### 5.1 Fast-Forward Merge

A fast-forward merge happens when the target branch has no new commits since the feature branch was created.

Git simply moves the target branch pointer forward.

Before merging:

```text
A --- B --- C  (main)
              \
               D --- E  (feature-login)
```

After merging:

```text
A --- B --- C --- D --- E  (main, feature-login)
```

There is no additional merge commit.

Command:

```bash
git switch main
git merge feature-login
```

### 5.2 Three-Way Merge

A three-way merge occurs when both branches have independent commits after branching from a common ancestor.

Before merging:

```text
          D --- E  (feature-login)
         /
A --- B --- C --- F  (main)
```

Git uses three points:

1. Common ancestor commit.
2. Latest commit of the current branch.
3. Latest commit of the branch being merged.

Git combines the changes and creates a new merge commit when the merge succeeds.

Command:

```bash
git switch main
git merge feature-login
```

To explicitly create a merge commit even when a fast-forward is possible:

```bash
git merge --no-ff feature-login
```

---

## 6. Understanding Merge Conflicts

A merge conflict occurs when Git cannot automatically combine changes from different branches.

It commonly happens when two branches modify the same lines of a file in different ways.

### Example Scenario

Suppose the main branch contains:

```text
Welcome to E-Commerce Application
```

The `feature-login` branch changes it to:

```text
Welcome to E-Commerce Login System
```

Meanwhile, the main branch changes the same line to:

```text
Welcome to Online Shopping Application
```

When the branches are merged, Git cannot automatically decide which version should be retained.

This results in a merge conflict.

### How Git Displays a Conflict

Git inserts special conflict markers into the file:

```text
<<<<<<< HEAD
Welcome to Online Shopping Application
=======
Welcome to E-Commerce Login System
>>>>>>> feature-login
```

Explanation:

- `<<<<<<< HEAD` indicates the current branch's content.
- `=======` separates the two conflicting versions.
- `>>>>>>> feature-login` indicates the incoming branch's content.

The developer must manually decide how the final content should look.

---

## 7. Resolving Merge Conflicts

Merge conflicts must be resolved manually or with a suitable merge tool.

### Steps to Resolve a Conflict

**Step 1: Check the repository status**

```bash
git status
```

Git identifies the files containing conflicts.

**Step 2: Open the conflicting file**

```bash
nano README.md
```

**Step 3: Decide which changes to retain**

For example, the final content could be:

```text
Welcome to E-Commerce Application
Login and Shopping Features
```

Remove all conflict markers:

- `<<<<<<<`
- `=======`
- `>>>>>>>`

**Step 4: Stage the resolved file**

```bash
git add README.md
```

**Step 5: Complete the merge**

```bash
git commit
```

Git creates the merge commit if one is required.

**Step 6: Verify the merge**

```bash
git status
git log --oneline --graph --all
```

### Important Commands During Conflict Resolution

| Command | Purpose |
|---|---|
| `git status` | Identify conflicted files |
| `git diff` | Inspect conflicting changes |
| `git add <file>` | Mark a conflict as resolved |
| `git commit` | Complete the merge |
| `git merge --abort` | Cancel the current merge and return to the pre-merge state |

Note: `git merge --abort` is useful when you want to abandon a merge conflict rather than resolve it.

---

## 8. Working with Remote Branches

A remote branch is a branch that exists in a remote repository such as GitHub.

Remote branches help developers share their work and collaborate with other team members.

### 8.1 View Local Branches

```bash
git branch
```

### 8.2 View Remote Branches

```bash
git branch -r
```

### 8.3 View All Branches

```bash
git branch -a
```

### 8.4 Push a Feature Branch

```bash
git push -u origin feature-login
```

This uploads the local branch to the remote repository and sets its upstream tracking branch.

### 8.5 Fetch Remote Changes

```bash
git fetch origin
```

Downloads information about remote branches and commits without automatically integrating them into the current branch.

### 8.6 Pull Remote Changes

```bash
git pull
```

Fetches remote changes and integrates them into the current branch according to the configured upstream and Git settings.

### 8.7 Delete a Remote Branch

```bash
git push origin --delete feature-login
```

Deletes the specified branch from the remote repository.

---

## 9. Git Branching Workflow in Real-World DevOps

In real-world software development, teams generally follow a structured branching workflow.

### Feature Branch Workflow

1. Developers clone the project repository.
2. They create a separate branch for a feature or bug fix.
3. They make changes and commit them.
4. They push the feature branch to GitHub.
5. They create a Pull Request.
6. Other developers review the code.
7. Automated CI/CD checks validate the changes.
8. After approval, the feature branch is merged into the main branch.
9. The merged code can proceed through the deployment pipeline.

### Example

For an E-Commerce application:

```text
main
 |
 |---- feature-login
 |
 |---- feature-payment
 |
 |---- feature-cart
 |
 |---- bugfix-checkout
```

Each branch represents independent development work.

After testing and review, the completed changes are merged into the main branch.

### Role in CI/CD

Git branching integrates with CI/CD tools such as GitHub Actions.

When a developer pushes changes or creates a Pull Request:

- A CI pipeline can automatically start.
- The application can be built.
- Automated tests can execute.
- Code quality checks can run.
- Deployment can happen after the required approvals and conditions are satisfied.

This helps maintain code quality and reduces the risk of introducing unstable changes into the main branch.

---

## 10. Practical Implementation

The following commands demonstrate the basic branching and merging workflow using a local Git repository.

### Step 1: Navigate to the practice repository

```bash
cd ~/devops-daily-learning/Day-03-Git-Fundamentals/git-practice
```

### Step 2: Check the current branch

```bash
git branch
```

### Step 3: Create a feature branch

```bash
git switch -c feature-login
```

### Step 4: Create a feature file

```bash
echo "Login functionality" > login.txt
```

### Step 5: Stage and commit the changes

```bash
git add login.txt
git commit -m "Add login functionality"
```

### Step 6: Switch to main

```bash
git switch main
```

### Step 7: Merge the feature branch

```bash
git merge feature-login
```

### Step 8: Verify the merged changes

```bash
ls
git log --oneline --graph --all
```

### Step 9: Delete the feature branch

```bash
git branch -d feature-login
```

### Step 10: Check repository status

```bash
git status
```

---

## 11. Key Learnings

- Understood Git branching and its importance.
- Learned how Git tracks branches using commit pointers.
- Understood the role of HEAD.
- Practised creating, switching, renaming, and deleting branches.
- Learned fast-forward and three-way merging.
- Understood why merge conflicts occur.
- Learned how to resolve merge conflicts.
- Explored remote branch management.
- Understood the role of branching in collaborative DevOps workflows.

---

## 12. Interview Questions and Answers

### 1. What is Git branching?

Git branching allows developers to create independent lines of development so that multiple features or fixes can be developed without directly modifying the main branch.

### 2. What is the difference between `git branch` and `git switch`?

`git branch` is used to list, create, rename, and delete branches. `git switch` is used to switch between branches or create and switch to a new branch.

### 3. What is HEAD in Git?

HEAD is a reference that identifies the currently checked-out branch or commit. Normally, it points to the current branch.

### 4. What is Git merging?

Git merging combines changes from one branch into another branch.

### 5. What is a fast-forward merge?

A fast-forward merge happens when the target branch has no independent commits after the feature branch was created. Git simply moves the target branch pointer forward.

### 6. What is a three-way merge?

A three-way merge combines changes from two branches using their common ancestor and the latest commits of both branches. Git typically creates a merge commit.

### 7. What is a merge conflict?

A merge conflict occurs when Git cannot automatically combine changes made in different branches, commonly because the same lines were modified differently.

### 8. How do you resolve a merge conflict?

Identify the conflicting file, edit it to create the desired final content, remove conflict markers, stage the resolved file using `git add`, and complete the merge.

### 9. What is the difference between `git fetch` and `git pull`?

`git fetch` downloads remote updates without integrating them into the current branch. `git pull` fetches updates and integrates them into the current branch.

### 10. What is the difference between local and remote branches?

A local branch exists in the local repository. A remote-tracking branch represents the state of a branch in a remote repository as last observed through fetching or pulling.

### 11. Why should developers use feature branches?

Feature branches allow independent development, make code reviews easier, support testing, and help protect the stability of the main branch.

### 12. What is the purpose of a Pull Request?

A Pull Request is a collaboration mechanism used to propose changes from one branch into another. It allows code review, discussion, and automated checks before merging.

### 13. What does `git merge --abort` do?

It attempts to cancel an in-progress merge and restore the working tree and index to their pre-merge state.

### 14. Why is Git branching important in CI/CD?

Branching allows teams to develop and validate changes independently. CI pipelines can run automated builds and tests on branches or Pull Requests before changes are integrated.

---

## Conclusion

Git branching and merging are essential parts of collaborative software development.

Branches allow developers to work independently, while merging integrates completed work into the main codebase. Understanding merge conflicts and their resolution helps maintain a clean and reliable repository.

These concepts are widely used in real-world DevOps environments, especially when working with GitHub, code reviews, and CI/CD pipelines.

**Day 4 Completed!**

#DevOps #Git #GitHub #GitBranching #GitMerge #MergeConflicts #VersionControl #100DaysOfDevOps