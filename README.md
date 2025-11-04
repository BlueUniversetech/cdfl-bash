# 🧭 cdfl - Change Directory Fuzzy Locator (for Bash)

A lightweight and powerful Bash function that lets you **jump to directories quickly** using partial names and [fzf](https://github.com/junegunn/fzf) for fuzzy searching.

---

## 🚀 Features

- 🔍 Fuzzy search for directories using `fzf`
- ⚡ Direct `cd` if the directory exists exactly
- 🧭 Customizable start directory (default: current folder)
- 🎨 Colored output and clear status messages
- ⌨️ Tab completion for directory names (in Bash)
- 🪶 Pure Bash — no external scripts needed

---

## 📦 Installation

### Option 1: Using `install.sh` (Recommended)

1. Make sure the script is executable:
```bash
chmod +x install.sh
Run the installer:

bash
Copy code
./install.sh
✅ This will:

Download cdfl.sh to ~/.my_cdfl_function

Add source ~/.my_cdfl_function to your ~/.bashrc if not already present

Reload your ~/.bashrc

After this, cdfl is ready to use.

Option 2: Manual Installation
Clone this repository:

bash
Copy code
git clone https://github.com/BlueUniversetech/cdfl-bash.git ~/cdfl-bash
Source it in your ~/.bashrc:

bash
Copy code
source ~/cdfl-bash/cdfl.sh
Reload your shell:

bash
Copy code
source ~/.bashrc
⚙️ Usage
bash
Copy code
cdfl <partial-directory-name> [start-directory]
Examples:

bash
Copy code
cdfl src
cdfl logs /var
cdfl project ~/Documents
Behavior:
Situation	What happens
Exact directory exists	Directly cd into it
Multiple matches found	Opens an interactive fzf list
No match found	Shows a red “No matches found” message
fzf not installed	Falls back to a simple find output

🧰 Dependencies
fzf — for fuzzy searching
Install via:

bash
Copy code
sudo apt install fzf   # Linux
brew install fzf       # Mac
🪄 Tab Completion
cdfl supports directory autocompletion in Bash.
When you type:

bash
Copy code
cdfl [TAB]
Bash will suggest available directories automatically.

🧑‍💻 Example Session
bash
Copy code
$ cdfl src
Select directory> 
> /home/user/src
  /home/user/projects/src-old
  /var/www/source

→ Changed directory to: /home/user/src
🔧 File Structure
bash
Copy code
cdfl-bash/
├── cdfl.sh        # Main Bash function
├── install.sh     # Installation script
└── README.md      # Documentation
📄 License
MIT License © 2025 BlueUniversetech

⭐ Support
If you like this tool, give the repository a ⭐ on GitHub!
Suggestions and pull requests are welcome.
