# Day 5 – Linux Package Management

## 1. Introduction to Package Management

Package management is the process of installing, updating, upgrading, configuring, and removing software in a Linux operating system.

In Ubuntu, software is distributed in the form of packages. A package contains the files and information required to install an application.

For example, if we want to install Git, Docker-related utilities, Nginx, or Python, we can use a package manager instead of manually downloading and installing every file.

Ubuntu uses **APT (Advanced Package Tool)** as its primary package management tool.

### Why is Package Management important in DevOps?

In DevOps, we frequently work with Linux servers.

We need to install software such as:

- Git for version control.
- Nginx for web serving.
- Python for scripting.
- Docker for containerization.
- curl for API and network testing.
- wget for downloading files.

Package management makes software installation and maintenance easier and more reliable.

## 2. What is APT?

APT stands for Advanced Package Tool.

It is the package management system used in Ubuntu and other Debian-based Linux distributions.

APT helps us:
- Install packages.
- Update package information.
- Upgrade installed packages.
- Remove unnecessary packages.
- Search for available packages.
- Manage package dependencies.

APT automatically handles dependencies required by the software being installed.

For example, if an application requires another library to work, APT can identify and install the required dependency.

## 3. Updating Package Information

Before installing software, we should update the local package information.

Command:

```bash
sudo apt update
```

### Explanation

- `sudo` executes the command with administrative privileges.
- `apt` invokes the package management tool.
- `update` refreshes the local package index from configured software repositories.

**Important:** `apt update` does not upgrade the installed applications. It only refreshes information about available package versions.

### When do we use it?

We generally execute this command before installing packages or checking for available updates.

## 4. Upgrading Installed Packages

To upgrade installed packages to newer available versions, use:

```bash
sudo apt upgrade
```

### Explanation

This command upgrades installed packages when newer versions are available.

APT resolves dependencies and may ask for confirmation before proceeding.

### Difference between update and upgrade

| Command | Purpose |
|---|---|
| `sudo apt update` | Refreshes package information |
| `sudo apt upgrade` | Upgrades installed packages |

Remember:

`update` refreshes package information, whereas `upgrade` updates installed software.

## 5. Installing Packages

We can install software using the `apt install` command.

Example: Installing Git.

```bash
sudo apt install git
```

Example: Installing curl.

```bash
sudo apt install curl
```

Installing multiple packages:

```bash
sudo apt install git curl wget
```

### Explanation

- `sudo` provides administrative privileges.
- `apt` manages packages.
- `install` specifies that we want to install software.
- Package names identify the software to install.

APT downloads the packages from configured repositories and installs them.

## 6. Checking Installed Software

After installing software, we should verify whether it is available.

For Git:

```bash
git --version
```

For Python:

```bash
python3 --version
```

For curl:

```bash
curl --version
```

For Nginx:

```bash
nginx -v
```

These commands display the installed software version.

We can also check whether a package is installed using:

```bash
dpkg -l git
```

`dpkg` is the low-level package management tool used by Debian-based Linux systems.

## 7. Searching for Packages

Sometimes we don't know the exact package name.

We can search for packages using:

```bash
apt search nginx
```

This displays packages related to Nginx available through the configured repositories.

Another example:

```bash
apt search python3
```

This helps identify available Python-related packages.

## 8. Viewing Package Information

To display information about a package:

```bash
apt show git
```

This displays details such as:

- Package name.
- Version.
- Description.
- Dependencies.
- Package size.
- Installation information.

This is useful when we want to understand a package before installing it.

## 9. Removing Packages

If we no longer need installed software, we can remove it.

Example:

```bash
sudo apt remove nginx
```

This removes the package but generally leaves its system-wide configuration files behind.

### Completely removing a package

```bash
sudo apt purge nginx
```

The purge command removes the package and its package-managed configuration files.

### Difference between remove and purge

| Command | Purpose |
|---|---|
| `apt remove` | Removes the package but keeps configuration files |
| `apt purge` | Removes the package and its package-managed configuration files |

Note: Neither command automatically removes user-created data or every file an application may have created.

## 10. Removing Unnecessary Dependencies

When we install software, additional dependencies may also be installed.

After removing the main application, some dependencies might no longer be required.

We can clean them using:

```bash
sudo apt autoremove
```

This removes automatically installed packages that are no longer required by other installed packages.

To clean downloaded package files from the local APT cache:

```bash
sudo apt clean
```

To remove downloaded package files that are no longer needed, while retaining some cached package files:

```bash
sudo apt autoclean
```

## 11. Understanding dpkg

`dpkg` is the low-level package management tool used in Ubuntu and Debian-based systems.

APT uses dpkg to install and manage packages locally.

The main difference:

- APT handles package repositories and dependency resolution.
- dpkg works directly with individual Debian package files and installed package information.

### Listing installed packages

```bash
dpkg -l
```

This displays the installed package list.

### Checking a particular package

```bash
dpkg -l nginx
```

### Finding the location of installed package files

```bash
dpkg -L git
```

This displays files installed by the Git package.

### Checking which package owns a file

```bash
dpkg -S /usr/bin/git
```

This helps identify which installed package provides a particular file.

## 12. Installing a .deb Package

Ubuntu software packages commonly use the `.deb` file format.

We can install a local Debian package using dpkg.

Example:

```bash
sudo dpkg -i package.deb
```

Here:
- `dpkg` invokes the Debian package manager.
- `-i` means install.
- `package.deb` is the local package file.

If dependencies are missing, dpkg may report dependency errors.

We can ask APT to resolve and install missing dependencies using:

```bash
sudo apt --fix-broken install
```

Only run this when there are actual broken or missing package dependencies to resolve.

## 13. Understanding Linux Software Repositories

A software repository is a location where software packages and package information are stored.

Ubuntu uses configured repositories to download software.

APT retrieves package information from these repositories.

The repository configuration determines which software sources Ubuntu can use.

### Viewing Repository Configuration

On modern Ubuntu versions, repository configuration may be stored in:

```bash
/etc/apt/sources.list.d/
```

Some systems also use:

```bash
/etc/apt/sources.list
```

To inspect the configuration directory:

```bash
ls -l /etc/apt/sources.list.d/
```

To inspect traditional sources.list when present:

```bash
cat /etc/apt/sources.list
```

On newer Ubuntu installations, repository files may use the `.sources` format.

### Why are repositories important?

Repositories help us:
- Download software from configured sources.
- Receive package updates.
- Install software dependencies.
- Maintain software through a central package management system.

## 14. Checking Package Update History

APT maintains logs that help us understand package management activity.

To inspect APT history:

```bash
sudo less /var/log/apt/history.log
```

To inspect package installation and removal activity:

```bash
sudo less /var/log/dpkg.log
```

These logs are useful when troubleshooting software installation or upgrade issues.

For example, if an application stopped working after a package upgrade, package logs may help identify what changed.

## 15. Practical Implementation

Let's practice package management using Ubuntu.

### Step 1: Refresh Package Information

```bash
sudo apt update
```

### Step 2: Install Git

```bash
sudo apt install git
```

### Step 3: Verify Git Installation

```bash
git --version
```

### Step 4: Install curl and wget

```bash
sudo apt install curl wget
```

### Step 5: Verify Installation

```bash
curl --version
wget --version
```

### Step 6: Search for Nginx

```bash
apt search nginx
```

### Step 7: View Nginx Package Information

```bash
apt show nginx
```

### Step 8: Install Nginx

```bash
sudo apt install nginx
```

### Step 9: Verify Nginx

```bash
nginx -v
```

### Step 10: Check Nginx Service

```bash
sudo systemctl status nginx
```

### Step 11: Remove Nginx (Optional Cleanup)

```bash
sudo apt remove nginx
```

If you want to completely remove its package-managed configuration:

```bash
sudo apt purge nginx
```

Finally:

```bash
sudo apt autoremove
```

**Note:** Do not remove Git, curl, or other software that you still need. Package removal in this exercise is optional.

## 16. Real-World DevOps Usage

Package management is commonly used during server provisioning and environment setup.

Consider a situation where a DevOps engineer needs to prepare an Ubuntu server for an application.

The engineer may need to:

1. Update package information.
2. Install Git to clone the application repository.
3. Install curl to test APIs.
4. Install Python for automation scripts.
5. Install Nginx as a web server.
6. Install monitoring or system utilities.
7. Apply security and software updates.

Example setup:

```bash
sudo apt update

sudo apt install -y \
  git \
  curl \
  wget \
  unzip \
  python3 \
  python3-pip
```

The `-y` option automatically answers yes to package manager confirmation prompts.

This is useful in automated setup scripts, but should be used carefully because it accepts package changes without interactive confirmation.

### Package Management in Automation

In DevOps, software installation is often automated using:

- Shell scripts.
- Ansible.
- Cloud-init.
- CI/CD pipelines.
- Server provisioning tools.

Instead of manually installing packages on every server, automation can execute the required installation steps consistently.

## 17. Common Errors and Troubleshooting

### Error 1: Permission denied

If you see a permission error while installing packages, use sudo:

```bash
sudo apt install git
```

Package installation normally requires administrative privileges.

### Error 2: Unable to locate package

Possible reasons:
- Incorrect package name.
- Package is not available in configured repositories.
- Package information is outdated.

Try:

```bash
sudo apt update
apt search <package-name>
```

### Error 3: Could not get lock

This can happen when another package management process is already running.

Check running package processes:

```bash
ps aux | grep -E 'apt|dpkg'
```

Wait for an existing update or installation process to finish.

Do not manually delete APT or dpkg lock files while package management processes are running.

### Error 4: Broken dependencies

Try:

```bash
sudo apt --fix-broken install
```

This attempts to resolve broken dependencies.

### Error 5: Repository connection failure

Possible reasons:
- Internet connectivity issues.
- DNS problems.
- Repository server unavailable.
- Incorrect repository configuration.

Check connectivity:

```bash
ping -c 4 google.com
```

You can also inspect repository configuration and try updating package information again.

## 18. Important Commands Reference

| Command | Purpose |
|---|---|
| `sudo apt update` | Refresh package information |
| `sudo apt upgrade` | Upgrade installed packages |
| `sudo apt install git` | Install Git |
| `sudo apt remove git` | Remove Git |
| `sudo apt purge git` | Remove Git and package-managed configuration |
| `sudo apt autoremove` | Remove unused dependencies |
| `sudo apt clean` | Clear downloaded package cache |
| `apt search nginx` | Search for a package |
| `apt show git` | View package information |
| `dpkg -l` | List installed packages |
| `dpkg -L git` | List files installed by a package |
| `dpkg -S /usr/bin/git` | Find which package owns a file |
| `sudo dpkg -i package.deb` | Install a local Debian package |
| `sudo apt --fix-broken install` | Resolve broken dependencies |

## 19. Key Learnings

After completing Day 5, we understand:

- What package management means in Linux.
- What APT is and why Ubuntu uses it.
- Difference between `apt update` and `apt upgrade`.
- How to install and remove software.
- Difference between `remove` and `purge`.
- How to search for and inspect packages.
- What dpkg does.
- How `.deb` packages are installed.
- What software repositories are.
- How to inspect package management logs.
- How package management is used in DevOps automation.
- How to troubleshoot common package management errors.

## 20. Interview Questions and Answers

### 1. What is package management in Linux?

Package management is the process of installing, updating, upgrading, configuring, and removing software packages in a Linux operating system.

### 2. What is APT?

APT stands for Advanced Package Tool. It is the package management tool used in Ubuntu and Debian-based distributions.

### 3. What is the difference between apt update and apt upgrade?

`apt update` refreshes the local package information, whereas `apt upgrade` upgrades installed packages to newer available versions.

### 4. How do you install a package in Ubuntu?

We use:

```bash
sudo apt install package-name
```

### 5. What is the difference between apt remove and apt purge?

`apt remove` removes the application but generally keeps package-managed configuration files. `apt purge` removes the application and its package-managed configuration files.

### 6. What is dpkg?

dpkg is a low-level Debian package management tool used to install, remove, and inspect `.deb` packages.

### 7. What is a software repository?

A software repository is a location that stores software packages and package information that package managers can retrieve.

### 8. What is the purpose of apt autoremove?

It removes automatically installed dependencies that are no longer required by other installed packages.

### 9. How do you check whether Git is installed?

We can execute:

```bash
git --version
```

### 10. How do you check installed packages?

We can use:

```bash
dpkg -l
```

### 11. What is a .deb file?

A `.deb` file is a Debian software package format used by Ubuntu and other Debian-based Linux distributions.

### 12. How do you install a local .deb file?

We can use:

```bash
sudo dpkg -i package.deb
```

Alternatively, `apt install ./package.deb` can install a local package while handling dependencies.

### 13. What does sudo do?

sudo allows an authorized user to execute a command with elevated privileges, commonly administrative privileges.

### 14. Why is package management important in DevOps?

It helps DevOps engineers install and maintain software consistently across servers and automate environment setup using scripts and configuration management tools.

### 15. Where can you check package installation logs?

APT history is available in `/var/log/apt/history.log`, and dpkg activity is recorded in `/var/log/dpkg.log`.

---

**End of Day 5 – Linux Package Management**