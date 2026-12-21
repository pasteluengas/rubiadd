# Rubiadd
Useful tool written in asm for x86-32 Linux to add Linkin Park's
song Rubia to any video at a specific moment, alternative to 
GNU Fortran (gfortran) which already did that in a slow an less 
efficient way.


requires libcurl, ffmpeg, and internet connection

## Compilation
```
nasm -felf32 rubiadd.asm
gcc -m32 -o rubiadd rubiadd.o
```

## Usage
```
./rubiadd <video> <seconds>
```
