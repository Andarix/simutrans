rem git svn log --oneline --limit=1 > status.txt

set /p string=<status.txt

echo #define REVISION %string:~1,5% > src/simutrans/revision.h

rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" src\nettool\Nettool.vcxproj /p:Configuration=Release;Platform=x64;MACHINE=X64;OutDir=..\..\build\;TargetName=Nettool_x64
rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" src\nettool\Nettool.vcxproj /p:Configuration=Release;Platform=ARM64;MACHINE=ARM64;OutDir=..\..\build\;TargetName=Nettool_arm64

rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" src\makeobj\Makeobj.vcxproj /p:Configuration=Release;Platform=x86;MACHINE=X86;OutDir=..\..\build\;TargetName=Makeobj_x86
rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" src\makeobj\Makeobj.vcxproj /p:Configuration=Release;Platform=x64;MACHINE=X64;OutDir=..\..\build\;TargetName=Makeobj_x64
rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" src\makeobj\Makeobj.vcxproj /p:Configuration=Release;Platform=ARM64;MACHINE=ARM64;OutDir=..\..\build\;TargetName=Makeobj_arm64

rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-GDI.vcxproj /p:Configuration=Release;Platform=x86;MACHINE=X86;OutDir=build\;TargetName=Simutrans_GDI_x86
rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-GDI.vcxproj /p:Configuration=Release;Platform=x64;MACHINE=X64;OutDir=build\;TargetName=Simutrans_GDI_x64
rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-GDI.vcxproj /p:Configuration=Release;Platform=ARM64;MACHINE=ARM64;OutDir=build\;TargetName=Simutrans_GDI_arm64

rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-SDL2.vcxproj /p:Configuration=Release;Platform=x86;OutDir=build\;TargetName=Simutrans_SDL2_x64

rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-SDL3.vcxproj /p:Configuration=Release;Platform=x64;OutDir=build\;TargetName=Simutrans_SDL3_x64
rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-SDL3.vcxproj /p:Configuration=Release;Platform=ARM64;OutDir=build\;TargetName=Simutrans_SDL3_arm64

rem "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" Simutrans-Server.vcxproj /p:Configuration=Release;Platform=x64;OutDir=build\

rem copy Simutrans_GDI.exe simutrans\Simutrans_GDI.exe
rem copy Simutrans_SDL2.exe simutrans\Simutrans_SDL2.exe
rem copy Simutrans_SDL3.exe simutrans\Simutrans_SDL3.exe
rem copy Simutrans_Server.exe simutrans\Simutrans_SDL2.exe
rem copy libs/SDL2.dll simutrans\SDL2.dll


rem libs\curl\curl.exe https://translator.simutrans.com/script/main.php?page=wrap
rem libs\curl\curl.exe https://translator.simutrans.com/data/tab/language_pack-Base+texts.zip > language_pack.zip
rem libs\7zip\7z.exe x language_pack.zip -osimutrans\text
rem Expand-Archive -Path language_pack.zip -DestinationPath simutrans/text

pause
