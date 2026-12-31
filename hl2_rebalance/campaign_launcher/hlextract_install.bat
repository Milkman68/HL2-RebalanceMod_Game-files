@echo off
SETLOCAL EnableDelayedExpansion
title HlExtract Installer

FOR /F "tokens=*" %%a in ('powershell -command $PSVersionTable.PSVersion.Major 2^>nul') do set powershell_version=%%a
if defined powershell_version if !powershell_version! geq 4 GOTO prompt
echo This script requires Windows PowerShell 4.0+ (included in Windows 8.1 and later)
pause & exit

:prompt
echo Description: This is an unnoficial installer for the HLLib program, created by Ryan "Nemesis" Gregg.
echo Half-Life 2 Rebalanced uses HLLib's HLExtract functionality for its Workshop campaign launcher
echo for extracting and scanning .vpk files.
echo:
echo Note: This installer's functionality is primarily built off of Mee2's work for their Garrysmod GWater 2 installer. 
echo:
echo About: (From official HLLib website:)
echo:
echo ==========================================================
echo:
echo HLLib is a package library for Half-Life that abstracts several package formats and provides a simple interface for all of them. 

echo HLLib is written in native C++ but exposes both a C and C++ interface which can be used in any C or C++ application (additional languages may also use the library with standard C imports). 
echo HLLib works natively in both Windows (x86 and x64) and Linux. BSP, GCF, NCF, PAK, VPK, WAD, XZP and uncompressed ZIP package formats are supported.
echo HLLib is an open source library licensed under the LGPL. It comes with the source code and binaries necessary to use it. 
echo An example application called HLExtract, which is licensed under the GPL, is also included. 
echo HLExtract is a command line utility written in C that can load all HLLib supported packages and extract multiple items from them while maintaining their directory structure. 
echo Also included is a C# HLExtract port called HLExtract.Net.
echo:
echo ==========================================================
echo:
echo Instructions: Type "install" and press Enter to automatically install HLExtract inside the current directory.
echo Entering anything else will close the program.
set /p choice="> "

cls
if %choice%==install GOTO installzip
exit

:installzip
setlocal
set filepath=%~dp0
pushd %filepath%\hllib
echo Downloading HLLib...
powershell -command [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest 'https://nemstools.github.io/files/hllib246.zip' -Out hllib246.zip

if not exist hllib246.zip (
	echo Download failed, Invalid Link
	pause
	exit
)

echo Decompressing...
powershell -command Expand-Archive hllib246.zip -Force
echo Installing...
xcopy /e /y /q hllib246 .
rmdir /s /q hllib246
del hllib246.zip
echo.
echo Finished Install
echo.
pause
exit
pause
