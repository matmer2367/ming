@echo off

if "%1" == "" (
    echo --AVAILABLE ARGS FOR: ming---------
    echo -install: installs mingw32 on local machine and does basic set up "(ADMIN ONLY)"
    echo -comp: Compiling process
)

if "%1" == "_installSetp" (
    echo ---CAUTION---------------------------------
    echo ensure this path is in your environment variables:
    echo "C:\Program Files\mingw32\bin\"
    SystemPropertiesAdvanced
)

if "%1" == "install" (
    git clone https://github.com/matmer2367/mingw32_build_gcc-14.2.0-llvm-19.1.7-mingw-w64ucrt-12.0.0-r3.git "%ProgramFiles%\mingw32"
    ming _installSetp
)

if "%1" == "comp" (
    if "%2" == "" (
        echo --INSTRUCTIONS------------
        echo to compile a .c file, use this command
        echo "gcc <file>.c -o <output_file>.exe"
    ) else if "%3" == "" (
        gcc %2
    ) else (
        gcc %2 -o %3
    )
)