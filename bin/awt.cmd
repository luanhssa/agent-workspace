@echo off
rem awt for PowerShell and cmd on Windows: runs bin\wt with Git Bash.
rem "wt" alone is Windows Terminal there. AGENT_WORKSPACE_BASH overrides the
rem bash to use; otherwise CLAUDE_CODE_GIT_BASH_PATH, then the bash next to git.
rem System32\bash.exe (WSL) is skipped on purpose.
setlocal
set "WT=%~dp0wt"
set "BASH_EXE="
if defined AGENT_WORKSPACE_BASH set "BASH_EXE=%AGENT_WORKSPACE_BASH%"
if not defined BASH_EXE if defined CLAUDE_CODE_GIT_BASH_PATH set "BASH_EXE=%CLAUDE_CODE_GIT_BASH_PATH%"
if not defined BASH_EXE for /f "delims=" %%G in ('where git 2^>nul') do (
  if not defined BASH_EXE if exist "%%~dpG..\bin\bash.exe" set "BASH_EXE=%%~dpG..\bin\bash.exe"
)
if not defined BASH_EXE (
  echo awt: Git Bash not found. Install Git for Windows or set AGENT_WORKSPACE_BASH. 1>&2
  exit /b 127
)
"%BASH_EXE%" "%WT%" %*
exit /b %errorlevel%
