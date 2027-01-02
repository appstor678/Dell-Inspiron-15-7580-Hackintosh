# Dell-Inspiron-15-7580-Hackintosh
OpenCore 1.0.8 EFI for Dell Inspiron 15 7580 (Whiskey Lake i5-8265U)

本项目旨在为戴尔灵越 7580 提供高版本 macOS 引导方案并向下兼容到macOS Catalina，需自行添加相应无线驱动（其实起初这个项目只是为13及以上且使用MacBook SMBIOS时的黑屏问题提供了显示补丁）

事先声明：我不会放弃对老系统的EFI更新，如果新EFI有对于遗留问题的修复也会同步发布针对老版本macOS的EFI包(所以以后一个Release可能会包含多个macOS的EFI)

- Sonoma、Sequia、Tahoe 全部版本稳定可用
- 实验性支持：Monterey（Ventura未测试）
- 无线采用 AirPortitlwm 方案管理
- 三码自己记得刷，我这个是占位的(空的应该也能开机吧)

## 修复进展：
- 正在尝试修复 OpenIntelWireless 遗留的睡眠唤醒重载网卡失败的问题，现在已经补齐唤醒重载网卡逻辑，可以搜索到网络但是无法连接(失败、再次尝试，实际上macOS11及以下是由Dortania官方GPRW补丁引起的，12及以上是OpenIntelWireless在2.2.0更改了睡眠后唤醒逻辑引起的)
- 
- HeliPort版本也有这个问题，这是我之前没注意到的

## 修复历史：
- 2026.12.28 (UTC+8 9:23AM～14:44PM)尝试修复HDMI输出时失败了😔
- 2026.12.29 (UTC+8 10:23AM～13:37PM)尝试修复DP视频输出失败了
- 2026.12.29 (UTC+8 13:48PM～20:51PM)尝试修复睡眠唤醒掉网卡失败了，这玩意他妈是英特尔的固件有问题，我也无能为力啊！(我的判断有误，返回的确实是0xFFFFFFFF，不过这是由 Dortania 官方提供的名为GPRW引起的，它将网卡定义为仅可从 S0 唤醒，实际上macOS用的是 S1 睡眠补丁会认为不满足条件拒绝初始化网卡，已修正，实测原先掉卡的10.15改完GPRW已经不掉卡了，正在逐个测试高版本，部分成功：11和10.15不掉网卡了)
- 2027.1.1（UTC+8 14:32PM～18:10PM）为macOS15添加了AWDL支持（AWDL仅支持15.7.3至15.8.x与26.7至26.7.5之间，macOS14的AWDL不支持 intelAC9560NGW，只支持AX210和AX200，macOS13及以下不支持AWDL，）
- 2027.1.2（UTC+8 0:11AM～10:23AM）尝试再次修复睡眠唤醒掉网卡（部分成功）

## 本项目为独立项目
与ppjjhh、queensferryme、老吴黑苹果工作室、OCBoot无任何关联，所有的SSDT补丁均(SSDT-Display.aml与SSDT-GFIX.aml除外)使用现有工具生成
- DarkyHArry我要单独说一嘴：他的是印度版的，与亚洲、美洲、欧盟版本的全部不通用，对于我们没有任何实际作用，就算有印度版机器的他的包也基本无法使用，纯亮机包，键盘都没驱动，感兴趣的[自己看吧](https://github.com/DarkyHArry/Hackintosh-Dell-7580)

## 不予修复：
 **HDMI视频输出：**
 由于HDMI物理直通MX150独立显卡，物理上就无法接收UHD620的
 视频信号，但由于MX150无法驱动所以连带HDMI也无法使用

 **DP视频输出：**
 USB-C DP可以接收UHD620的视频信号，但是与macOSeDP输出
 冲突，DP在CON1端口，macOS的eDP默认端口就在CON1，eDP在
 CON0，SSDT-Display.aml的作用是把CON1端口映射到CON0来
 点亮eDP，CON0在Apple原生驱动里才是DP(新款MacBook有
 HDMI，但是单独走原生雷雳TP口)但CON0在macOS是DP，由于
 WEG限制只能单次映射，CON1映射到CON0点亮eDP后不能再把
 CON0映射回CON1。然后OCBoot和老吴黑苹果工作室的EFI能点亮
 DP是因为他们两个就没做任何映射，DP输出的视频信号原本是
 给eDP的，所以他们的eDP都是黑的，详见[v1.4 Release](https://github.com/appstor678/Dell-Inspiron-15-7580-Hackintosh/releases/tag/v1.4/)

## 关于独显
独显 MX150 在 macOS 下无法驱动，默认屏蔽(要是有哪些不信邪的犟种不信邪也可以关闭ACPI的dGPU.aml，可能会黑屏或者Kernel panic，别怪我没提醒你)

## 获取 EFI
前往 [Releases](https://github.com/appstor678/Dell-Inspiron-15-7580-Hackintosh/releases) 下载(主要是方便记更新日志)。

## BIOS 基础要求
1. 关闭 Secure Boot
2. DVMT 设置为 64M
3. 关闭 CFG Lock（或使用补丁绕过）
4. SATA 模式设置为 AHCI

## 声明
项目仅用于技术学习与研究，黑苹果存在兼容性限制，使用风险自负。
(别问我为什么bug那么多，修好了就是知道为什么并解决了，至于没修好的…我也不知道为什么会出这个bug😅😅😅)
