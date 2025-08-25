# NixOS Minimal Setup với Hyprland và Ghostty

Hướng dẫn cài đặt NixOS minimal với Wayland compositor Hyprland và terminal Ghostty.

## Tổng quan

Setup này bao gồm:
- **User**: mata
- **Window Manager**: Hyprland (Wayland compositor)
- **Terminal**: Ghostty (với Alacritty làm backup)
- **Shell**: Zsh với Oh My Zsh
- **Status Bar**: Waybar
- **Application Launcher**: Wofi
- **Notifications**: Dunst
- **File Manager**: Thunar

## Cài đặt

### 1. Cài đặt NixOS cơ bản

1. Boot từ USB NixOS installer
2. Partition ổ cứng:
   ```bash
   # Ví dụ cho UEFI system
   parted /dev/sda -- mklabel gpt
   parted /dev/sda -- mkpart ESP fat32 1MiB 512MiB
   parted /dev/sda -- set 1 esp on
   parted /dev/sda -- mkpart primary 512MiB 100%
   ```

3. Format partitions:
   ```bash
   mkfs.fat -F 32 -n boot /dev/sda1
   mkfs.ext4 -L nixos /dev/sda2
   ```

4. Mount partitions:
   ```bash
   mount /dev/disk/by-label/nixos /mnt
   mkdir -p /mnt/boot
   mount /dev/disk/by-label/boot /mnt/boot
   ```

### 2. Tạo configuration

1. Generate hardware config:
   ```bash
   nixos-generate-config --root /mnt
   ```

2. Copy file configuration.nix vào `/mnt/etc/nixos/`
3. Copy file hyprland.conf vào `/mnt/home/mata/.config/hypr/` (tạo thư mục nếu chưa có)

### 3. Cài đặt system

```bash
nixos-install
```

### 4. Thiết lập password và reboot

```bash
nixos-enter --root /mnt
passwd mata  # Đặt password cho user mata
passwd root  # Đặt password cho root (optional)
exit
reboot
```

## Sử dụng sau khi cài đặt

### Đăng nhập
- Login với user: `mata`
- Hyprland sẽ tự động start

### Keybindings cơ bản

| Phím tắt | Chức năng |
|----------|-----------|
| `Super + Q` | Mở Ghostty terminal |
| `Super + R` | Mở application launcher (Wofi) |
| `Super + E` | Mở file manager (Thunar) |
| `Super + C` | Đóng window hiện tại |
| `Super + V` | Toggle floating mode |
| `Super + 1-9` | Chuyển workspace |
| `Super + Shift + 1-9` | Di chuyển window tới workspace |
| `Print` | Screenshot vùng chọn |
| `Shift + Print` | Screenshot toàn màn hình |

### Cập nhật system

```bash
sudo nixos-rebuild switch
```

## Tùy chỉnh

### Hyprland
- Config file: `~/.config/hypr/hyprland.conf`
- Restart Hyprland: `Super + M` (exit) rồi login lại

### Ghostty
- Config sẽ được tạo tự động tại `~/.config/ghostty/config`

### Waybar
- Config file: `~/.config/waybar/config`

## Packages đã cài đặt

### System packages:
- Hyprland (Wayland compositor)
- Ghostty (terminal emulator)
- Waybar (status bar)
- Wofi (application launcher)
- Dunst (notification daemon)
- NetworkManager
- PipeWire (audio)

### User packages cho mata:
- Development: git, neovim, curl, wget
- Utilities: htop, tree, ranger, thunar
- Media: grim, slurp, swww
- Fonts: Nerd Fonts, Noto fonts

## Troubleshooting

### Nếu Hyprland không start:
1. Check logs: `journalctl -u display-manager`
2. Try manual start: `Hyprland`

### Nếu Ghostty không hoạt động:
1. Fallback terminal: `Super + Alt + T` để mở Alacritty
2. Check installation: `which ghostty`

### Audio không hoạt động:
1. Check PipeWire: `systemctl --user status pipewire`
2. Restart audio: `systemctl --user restart pipewire`

## Ghi chú

- File này tương thích với NixOS 24.05
- Timezone được set cho Vietnam (Asia/Ho_Chi_Minh)
- Locale hỗ trợ tiếng Việt
- System sử dụng systemd-boot (UEFI)
- Tự động garbage collection mỗi tuần
