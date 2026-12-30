# Asuka_grub_theme
**Akusa theme was created for 1920x1080 screen resolution.**

## Screenshot
![preview](preview.png)

## Installation
Clone the repository:
```bash
git clone https://github.com/Shammanik/Asuka_grub_theme.git
```
Go to the directory:
```bash
cd Asuka_grub_theme/
```
Run the installation script with sudo:
```bash
sudo ./install.sh
```

Script automatically copies files in `/usr/share/grub/themes/`, modifies `/etc/default/grub` and updates grub config.

## Manual Installation
Clone the repository:
```bash
git clone https://github.com/Shammanik/Asuka_grub_theme.git
```
Go to the directory:
```bash
cd Asuka_grub_theme/asuka
```
Make directory and copy files:
```bash
mkdir -p /usr/share/grub/themes/Asuka_grub_theme && cp * /usr/share/grub/themes/Asuka_grub_theme
```
Check `/etc/default/grub` for correctness:
```bash
GRUB_THEME="/usr/share/grub/themes/Asuka_grub_theme/theme.txt"
GRUB_BACKGROUND="/usr/share/grub/themes/Asuka_grub_theme/background.jpg"
GRUB_GFXMODE=1920x1080,auto
#GRUB_TERMINAL=console
#GRUB_TERMINAL_OUTPUT=console
```
After all update grub:
```bash
# for ubuntu
sudo update-grub
# for arch
sudo grub-mkconfig -o /boot/grub/grub.cfg
```
If you use another distribution use Your command, that update grub

**Pay attention.** Theme was created and tested only on Arch and Ubuntu. 

If You have different distribution, change `install.sh` or report issue to the [issue](https://github.com/Shammanik/Asuka_grub_theme/issues) page.

## Thanks
**Now Asuka grub theme is only for 1920x1080 resolution.**

You can manually change background.png on Your own or improve photo quality.

Maybe in a future I will make theme for every linux distribution and for a lot of resolutions.


This theme was inspired by [Wuthering](https://github.com/vinceliuice/Wuthering-grub2-themes) and [Sekiro](https://github.com/AbijithBalaji/sekiro_grub_theme) themes.