# Asuka_grub_theme
**Akusa theme was created for 1920x1080 screen resolution.**

## Screenshot
![preview](preview.png)

## Installation
Clone the repository:
```
git clone https://github.com/Shammanik/Asuka_grub_theme.git
```
Go to the directory:
```
cd Asuka_grub_theme/
```
Run the installation script with sudo:
```
sudo ./install.sh
```

Script automatically copies files in `/usr/share/grub/themes/`, modifies `/etc/default/grub` and updates grub config.

## Manual Installation
Clone the repository:
```
git clone https://github.com/Shammanik/Asuka_grub_theme.git
```
Go to the directory:
```
cd Asuka_grub_theme/asuka
```
Make directory and copy files:
```
mkdir -p /usr/share/grub/themes/Asuka_grib-theme && cp * /usr/share/grub/themes/Asuka_grib-theme
```
Check `/etc/default/grub` for correctness:
```
GRUB_THEME=\"${THEME_DIR}/theme.txt
GRUB_BACKGROUND=\"${THEME_DIR}/background.jpg
GRUB_GFXMODE=1920x1080,auto
#GRUB_TERMINAL=console
#GRUB_TERMINAL_OUTPUT=console
```
After all update grub:
```
# for ubuntu
sudo update-grub
# for arch
grub-mkconfig -o /boot/grub/grub.cfg
```
If you use another distribution use Your command, that update grub

**Pay attention.** Theme was created and tested only on Arch and Ubuntu. 

If You have different distribution, change `install.sh` or report issue to the [issue](https://github.com/Shammanik/Asuka_grub_theme/issues) page.

## Thanks
**Now Asuka grub theme is only for 1920x1080 resolution.**

You can manually change background.png on Your own or improve photo quality.

Maybe in a future I will make theme for every linux distribution and for a lot of resolutions.


This theme was inspired by [Wuthering](https://github.com/vinceliuice/Wuthering-grub2-themes) and [Sekiro](https://github.com/AbijithBalaji/sekiro_grub_theme) themes.