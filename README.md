# OSS-AUDIT-24BCE11058
The Open Source Audit : A Capstone Project for OSS NGMC Course

- **OSS Audit — Vindhya Agarwal**
- **Roll Number:** 24BCE11058
- **Course:** Open Source Software
- **Chosen Software:** Python

## Dependencies
- Ubuntu/Linux system
- Python 3 (`sudo apt install python3`)
- bash (pre-installed on Ubuntu)

## Prerequisites
This project runs on Linux. If you are on Windows, first install WSL:
1. Open PowerShell as Administrator
2. Run: `wsl --install`
3. Restart your laptop
4. Open Ubuntu from the Start menu

## How to Set Up and Run

### Step 1 — Install Dependencies
```bash
# Update package list
sudo apt update

# Install Python 3 (if not already installed)
sudo apt install python3
```

### Step 2 — Clone the Repository
```bash
git clone https://github.com/VindhyaAgarwal/oss-audit-24BCE11058.git
cd oss-audit-24BCE11058
```

### Step 3 — Make all scripts executable
```bash
chmod +x script1.sh script2.sh script3.sh script4.sh script5.sh
```

### Step 4 — Run any script
```bash
./script1.sh        # System Identity Report
./script2.sh        # FOSS Package Inspector
./script3.sh        # Disk and Permission Auditor
./script4.sh /var/log/syslog "error"  # Log File Analyzer
./script5.sh        # Manifesto Generator
```
## Description of Each Script

## Script 1 — System Identity Report
Script 1 displays the system information and open source audit details. It first stores data such as the student name and software choice in variables. Then it collects system information using command substitution "($())" fetching the kernel version, username, uptime, distro name and current date. Finally it displays everything as a formatted report.
- Concepts used: variables, echo, command substitution $(), and basic output formatting.

To run:
```bash
chmod +x script1.sh
./script1.sh
```

## Script 2 — FOSS Package Inspector
Script 2 basically checks whether python is installed in our system or not and if it is installed then finds its version, and uses a case statement to print a short description of its purpose based on the 
package name. 
Since we're on Ubuntu (not RPM-based), we use dpkg -l instead and we see &>/dev/null which means throw away all output that I don't want to see it, I just want to know if the command worked or not.
The if checks whether the command succeeded — meaning, did it find the python3 package or not. Also, if python is installed then it showed the version of it, and printed the philosophy note. 
- Concepts used: if-then-else, case statement, dpkg -l, &>/dev/null, pipe with grep.

To run:
```bash
chmod +x script2.sh
./script2.sh
```

## Script 3 — Disk and Permission Auditor
Script 3 uses a for loop that loops through a list of important system directories and reports: how much 
space each uses, and the owner and permissions of the directory.
It uses list of directories to audit like "/etc", "/var/log", "/home", "/usr/bin", "/tmp" and loop through each of them and get permissions, owner and group. It also check for python's config directory.
- Concepts used: for loop, arrays, ls -ld, du, awk, if-else.

To run:
```bash
chmod +x script3.sh
./script3.sh
```

## Script 4 —  Log File Analyzer 
Script 4 uses a while-read loop and if-then inside it that reads a log file line by line, counts how many lines contain a keyword (like ERROR or WARNING), and prints a summary. 
A log file is a diary of everything that happened in a system or program. So Script 4 opens a log file (stored in /var/log/syslog which is main system log that records everything happening on Linux system), read it line by line, and count how many lines contain a keyword like Error, Finished, Mounted, Starting  or Skipped.
- Concepts used: while read loop, if-then, counter variables, command-line arguments ($1).

To run:
```bash
chmod +x script4.sh
./script4.sh /var/log/syslog "error"
```

## Script 5 — The Open Source Manifesto Generator 
Script 5 is the most creative script. It generates a personalised open source philosophy statement by asking the user three questions interactively, then composing a short paragraph using their answers and saving it to a .txt file.
It gets the user input through read and store it in variables, then gets current date and username and finally compose and save the manifesto and then displays it.
- Concepts used: read for user input, string concatenation, writing to a file with >, date 
command, aliases concept demonstrated via a comment. 

To run:
```bash
chmod +x script5.sh
./script5.sh
```


