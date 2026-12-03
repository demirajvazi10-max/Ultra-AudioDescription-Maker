@echo off
rem Moves build.yml into .github\workflows (where GitHub looks for it), then deletes itself.
cd /d "%~dp0"
mkdir ".github\workflows" 2>nul
move /y "build.yml" ".github\workflows\build.yml"
echo GitHub workflow is in place: .github\workflows\build.yml
pause
del "%~f0"
