@echo off
title CodePath - Generating Site...
color 0A

echo.
echo  =======================================
echo    CodePath - Generating Team Data...
echo  =======================================
echo.

:: Write team-data.js from team.txt
echo var teamMembers = [ > team-data.js
for /f "delims=" %%a in (team.txt) do (
    echo   "%%a", >> team-data.js
)
echo ]; >> team-data.js

echo  [OK] team-data.js created successfully!
echo  [OK] Opening CodePath site...
echo.

:: Open the site
start index.html

echo  Done! Have fun ^& keep coding! ^<3
echo.
pause