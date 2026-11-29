AI CONTENT STUDIO - QUICK SETUP
================================

FILES
-----
setup.bat         Double-click this on Windows to start setup.
setup.ps1         Main setup script.
requirements.txt  Python package list.
.gitignore        Prevents temporary files and generated media from being committed.

FIRST-TIME SETUP ON A COMPUTER
------------------------------
1. Copy/extract these files into the AI_Content_Studio project root.
2. Install Python 3.10 or newer:
   https://www.python.org/downloads/
   During installation, enable "Add Python to PATH".
3. Install FFmpeg and add its bin folder to Windows PATH:
   https://ffmpeg.org/download.html
4. Open the AI_Content_Studio folder in VS Code.
5. Double-click setup.bat, OR open the VS Code terminal in the project root
   and run: .\setup.bat
6. Wait for "SETUP COMPLETED".

NEXT TIME ON THE SAME COMPUTER
------------------------------
Open the project folder in VS Code and activate the existing environment:
   .\.venv\Scripts\Activate.ps1

If dependencies have changed, run:
   .\.venv\Scripts\python.exe -m pip install -r requirements.txt

WHEN USING A DIFFERENT COMPUTER
-------------------------------
Copy the project files, but do NOT copy the .venv folder.
Install Python and FFmpeg on that computer, then run setup.bat.
The script will create a fresh local .venv and install the listed packages.

IMPORTANT
---------
- Run setup.bat from the AI_Content_Studio project root.
- The setup script does not install Python or FFmpeg; those are separate system
  applications.
- Keep API keys and passwords out of scripts and public repositories.
- requirements.txt is intentionally minimal. Add packages only when a feature
  actually needs them.
