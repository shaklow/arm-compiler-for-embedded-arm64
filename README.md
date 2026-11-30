# Arm Compiler for Embedded 6.24 · Arch Linux ARM

这个配方在 `aarch64` 的 Arch Linux ARM 上使用 Arm 官方归档打包 AC6 6.24。`makepkg` 会下载归档并校验 SHA-256。安装目录为 `/opt/arm-compiler-for-embedded`。 [Arm 官方下载说明](https://learn.arm.com/install-guides/armclang/#artifactory)

## 构建和安装

在仓库根目录用普通用户运行以下命令。编译器安装后占约 1.8 GiB，打包时还需要下载和解包空间。

```sh
sudo pacman -S --needed base-devel
makepkg -csi
```

## 激活许可证

非商业用途可用运行编译器的账号激活 Keil MDK Community。`armlm inspect` 应显示 `Keil MDK Community`。 [Arm 社区许可指南](https://learn.arm.com/learning-paths/embedded-and-microcontrollers/vcpkg-tool-installation/licenseactivation/)

```sh
armlm activate -product KEMDK-COM0 -server https://mdk-preview.keil.arm.com
armlm inspect
armclang --version
```

## 在 EIDE 中使用

项目工具链选 **AC6**，然后在 VS Code 的 `settings.json` 中设置安装目录。

```json
{
  "EIDE.ARM.ARMCC6.InstallDirectory": "/opt/arm-compiler-for-embedded"
}
```

此配方基于 CloverGit 维护的 AUR 包。编译器的许可条款随 Arm 官方归档安装。 [AUR 原配方](https://aur.archlinux.org/packages/arm-compiler-for-embedded)
