# Dell-Inspiron-15-7580-Hackintosh
OpenCore 1.0.8 EFI for Dell Inspiron 15 7580 (Whiskey Lake i5-8265U)

本项目旨在为戴尔灵越 7580 提供高版本 macOS 引导方案并向下兼容到macOS BigSur，需自行添加相应无线驱动（其实起初这个项目只是为13及以上且使用MacBook SMBIOS时的黑屏问题提供了显示补丁）
- Sonoma、Sequia、Tahoe 全部版本稳定可用
- 实验性支持：无
- 无线采用 AirPortitlwm 方案管理
- 我在2026.12.28尝试修复HDMI输出时失败了😔
- 1026.12.29尝试修复DP视频输出失败了

-不予修复：
HDMI视频输出：
由于HDMI物理直通MX150独立显卡，物理上就无法接收UHD620的视频信号，但由于MX150无法驱动所以连带HDMI也无法使用

DP视频输出：
USB-C DP可以接收UHD620的视频信号，但是与macOSeDP输出冲突，DP在CON1端口，macOS的eDP默认端口就在CON1，eDP在CON0，SSDT-Display.aml的作用是把CON1端口映射到CON0来点亮eDP，CON0在Apple原生驱动里才是DP(新款MacBook有HDMI，但是单独走原生雷雳TP口)但CON0在macOS是DP，由于WEG限制只能单次映射，CON1映射到CON0点亮eDP后不能再把CON0映射回CON1。然后OCBoot和老吴黑苹果工作室的EFI能点亮DP是因为他们两个就没做任何映射，DP输出的视频信号原本是给eDP的，所以他们的eDP都是黑的，详见[v1.4 Release]
(https://github.com/appstor678/Dell-Inspiron-15-7580-Hackintosh/releases/tag/v1.4/)

独显 MX150 在 macOS 下无法驱动，默认屏蔽(要是有哪些不信邪的犟种不信邪也可以关闭ACPI的dGPU.aml，可能会黑屏或者Kernel panic，别怪我没提醒你)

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
