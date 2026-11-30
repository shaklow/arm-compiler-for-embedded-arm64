# Arm Compiler for Embedded 6.24 · Arch Linux ARM

这个配方在 `aarch64` 的 Arch Linux ARM 上使用 Arm 官方归档打包 AC6 6.24。`makepkg` 会下载归档并校验 SHA-256。安装目录为 `/opt/arm-compiler-for-embedded`。 [Arm 官方下载说明](https://learn.arm.com/install-guides/armclang/#artifactory)

## 一键安装

在 Arch Linux ARM 上用有 `sudo` 权限的普通用户运行以下命令。`install.sh` 会准备打包依赖，再调用 `makepkg` 校验、打包并安装编译器。安装后占约 1.8 GiB，打包时还需要下载和解包空间。

```sh
curl -fsSLo install-ac6.sh https://raw.githubusercontent.com/shaklow/arm-compiler-for-embedded-arm64/main/install.sh && bash install-ac6.sh
```

如果已经克隆仓库，在仓库根目录执行。

```sh
./install.sh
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
