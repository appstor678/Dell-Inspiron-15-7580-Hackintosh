# Dell-Inspiron-15-7580-Hackintosh
OpenCore 1.0.8 EFI for Dell Inspiron 15 7580 (Whiskey Lake i5-8265U)

本项目旨在为戴尔灵越 7580 提供高版本 macOS 引导方案并向下兼容到macOS BigSur，需自行添加相应无线驱动（其实起初这个项目只是为13及以上且使用MacBook SMBIOS时的黑屏问题提供了显示补丁）
- Sonoma、Sequia、Tahoe 全部版本稳定可用
- 实验性支持：无
- 无线采用 AirPortitlwm 方案管理
- 我在2026.12.28尝试修复HDMI输出时失败了😔

独显 MX150 在 macOS 下无法驱动，默认屏蔽。

## 获取 EFI
前往 [Releases](https://github.com/appstor678/Dell-Inspiron-15-7580-Hackintosh/releases) 下载。

## BIOS 基础要求
1. 关闭 Secure Boot
2. DVMT 设置为 64M
3. 关闭 CFG Lock（或使用补丁绕过）
4. SATA 模式设置为 AHCI

## 声明
项目仅用于技术学习与研究，黑苹果存在兼容性限制，使用风险自负。
(别问我为什么bug那么多，修好了就是知道为什么并解决了，至于没修好的…我也不知道为什么会出这个bug😅😅😅)
