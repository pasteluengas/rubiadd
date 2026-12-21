# Rubiadd
Useful tool written in asm for x86-32 Linux to add Linkin Park's
song Rubia to any video at a specific moment, alternative to 
Microsoft's FrontPage, which already did that in a slow an less 
efficient way.


requires libcurl, ffmpeg, and internet connection

## Compilation
```
nasm -felf32 rubiadd.asm
gcc -m32 -o rubiadd rubiadd.o
```
<small>If youre in a modern, x86_64 computer, you may like to install [or generate the .so of libcurl:i386]</small>

## Usage
```
./rubiadd <video> <seconds>
```
