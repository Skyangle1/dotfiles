# 🐧 Arch Linux + Hyprland Dotfiles

![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-56E0A3?style=for-the-badge)
![Zsh](https://img.shields.io/badge/Zsh-Oh_My_Zsh-1793D1?style=for-the-badge&logo=zsh)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

Personal dotfiles configuration for **Arch Linux** with **Hyprland** Wayland compositor. Optimized for productivity, aesthetics, and stability.

> ⚠️ **Backup & Reference** — These dotfiles serve as a stable configuration backup. Use as reference for your own setup or fork to customize.

## 📸 Screenshot

![Desktop Preview](assets/preview.png)

> 📷 *Add your screenshot in `assets/preview.png`*

## 🗂️ Structure

```
dotfiles/
├── .bashrc                  # Bash configuration
├── .bash_profile            # Bash login profile
├── .bash_logout             # Bash logout script
├── .zshrc                   # Zsh configuration (Oh My Zsh)
├── .p10k.zsh                # Powerlevel10k theme config
├── .xinitrc                 # X11 init script
├── .Xresources              # X11 resources
├── .gitconfig               # Git configuration (sanitize before use)
├── .gitignore               # Global git ignore
├── .nanorc                  # Nano editor configuration
├── .shell.pre-oh-my-zsh     # Pre Oh My Zsh shell config
└── .config/
    ├── hypr/                # Hyprland WM configuration
    │   ├── hyprland.conf    # Main Hyprland config
    │   ├── hypridle.conf    # Idle daemon config
    │   └── hyprlock.conf    # Lock screen config
    ├── kitty/               # Kitty terminal configuration
    └── nvim/                # Neovim configuration
```

## 🚀 Quick Start

### 1. Backup Your Current Config

```bash
mkdir -p ~/dotfiles-backup
cp -r ~/.config/hypr ~/dotfiles-backup/
cp ~/.zshrc ~/.bashrc ~/.xinitrc ~/dotfiles-backup/
```

### 2. Clone This Repository

```bash
git clone https://github.com/Skyangle1/dotfiles.git ~/dotfiles
```

### 3. Apply Configuration

**Option A: Symlink (Recommended)**
```bash
# Link individual files
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.bashrc ~/.bashrc
ln -sf ~/dotfiles/.xinitrc ~/.xinitrc

# Link config directories
ln -sfn ~/dotfiles/.config/hypr ~/.config/hypr
ln -sfn ~/dotfiles/.config/kitty ~/.config/kitty
```

**Option B: Copy Files**
```bash
cp ~/dotfiles/.zshrc ~/
cp ~/dotfiles/.bashrc ~/
cp -r ~/dotfiles/.config/hypr ~/.config/
```

### 4. Reload

```bash
# For shell configs
source ~/.zshrc  # or source ~/.bashrc

# For Hyprland
# Press SUPER + Q to reload, or restart Hyprland
```

## ⚙️ Prerequisites

### Required Packages

```bash
# Core
sudo pacman -S hyprland zsh git curl wget

# Terminal
sudo pacman -S kitty

# Editor
sudo pacman -S neovim nano

# Shell theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

### Optional (for full experience)

```bash
# Status bar
yay -S waybar

# App launcher
sudo pacman -S rofi-wayland

# Notifications
sudo pacman -S dunst

# Wallpaper
sudo pacman -S swww

# Lock screen
sudo pacman -S hyprlock hypridle

# File manager
sudo pacman -S nnn yazi
```

## 🎨 Keybindings

### Hyprland (Default)

| Keybinding | Action |
|------------|--------|
| `SUPER + Q` | Reload Hyprland config |
| `SUPER + Return` | Open terminal (kitty) |
| `SUPER + Space` | Toggle floating |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + 1-9` | Switch workspace |
| `SUPER + Shift + 1-9` | Move window to workspace |
| `SUPER + L` | Lock screen |
| `SUPER + Shift + E` | Exit Hyprland |

> 💡 Check `.config/hypr/hyprland.conf` for all keybindings

## 🔧 Customization

### Change Your GitHub Info

Edit `.gitconfig`:
```ini
[user]
    name = Your Name
    email = your@email.com
```

### Change Shell

```bash
# Switch to zsh
chsh -s $(which zsh)

# Switch to bash
chsh -s $(which bash)
```

### Modify Hyprland Theme

Edit colors in `.config/hypr/hyprland.conf`:
```ini
col.active_border = rgba(33ccffee) rgba(00ff99ee) 45deg
col.inactive_border = rgba(595959aa)
```

## 🛡️ Security Notes

- 🔑 **Never commit** SSH keys, GPG keys, or passwords
- 📧 **Update email** in `.gitconfig` before using
- 🔒 **Review** all configs before applying to your system
- 🚫 **Do not share** personal tokens or credentials

## 📋 Troubleshooting

### Hyprland won't start
```bash
# Check for config errors
hyprctl configerrors

# Check logs
journalctl --user -u hyprland
```

### Terminal looks wrong
```bash
# Reload terminal config
# Kitty: SUPER + Shift + F5 (if configured)
# Or restart kitty
```

### Shell theme not loading
```bash
# Reinstall Powerlevel10k
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

## 📄 License

This project is licensed under the [MIT License](LICENSE).

## 🤝 Contributing

Feel free to:
- Report issues
- Suggest improvements
- Fork and customize

## ⭐ Support

If these dotfiles help you, consider giving a ⭐ star!

---

Made with ❤️ for the Linux community

**Last updated:** April 2026
