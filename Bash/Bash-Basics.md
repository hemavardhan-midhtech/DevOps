# Bash basics and WSL

[Topic index](README.md) · Lessons 40, 41 and 43

The terminal is the window where you type. The shell reads commands. Bash is a shell that also supports scripts, arrays and functions. WSL runs a Linux environment on Windows.

## Which machine am I checking?

In Windows PowerShell, run `wsl --list --verbose` to list installed distributions. Open Ubuntu and run these commands there.

~~~bash
hostname
whoami
pwd
bash --version | head -n 1
ps -p 1 -o comm=
~~~

| Output | What it tells you |
| --- | --- |
| Hostname | Which environment will supply disk and memory readings |
| Username | Which permissions the script inherits |
| Working directory | Where relative paths start |
| Bash version | Whether Bash is installed |
| Process 1 | Whether systemd is running as the init process |

If the React site runs on EC2, a disk check in local Ubuntu measures the local Linux environment. Connect to the intended lab host and check its hostname first. Changing an HTTP URL only changes the web request.

**Try it.** Run `bash -c 'echo "$BASH_VERSION"'`. This starts Bash explicitly. A script containing Bash arrays can fail under `sh` even when Bash is installed.
