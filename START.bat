@echo off
title Explore Riyadh
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1" -Port 8004
if errorlevel 1 pause
