# CoreWing 电脑版

CoreWing 调参 App 的电脑版 (Windows)。

## 下载

**[下载最新版 CoreWing-windows-x64.zip](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/latest/download/CoreWing-windows-x64.zip)**

历史版本见 [Releases](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases)。

## 使用

1. 系统要求: Windows 10 / 11, 64 位。
2. 解压 zip, 运行 `CoreWing\CoreWing.exe` (整个文件夹要放在一起, 不要只拷出 exe)。
3. 程序未签名, 首次运行如被 SmartScreen 拦截, 点"更多信息 → 仍要运行"。

### 驱动

- 串口连接飞控: 一般免驱; 个别 USB 转串口芯片 (CP210x / CH340) 需要装各自的驱动。
- 飞控固件烧录 (DFU 模式) 和 OpenIPC 网卡: 需要先用 [Zadig](https://zadig.akeo.ie/) 给设备装 WinUSB 驱动, 否则能看到设备但打不开。

## 关于本仓库

本仓库只负责编译, 不包含应用源码: 工作流用只读部署密钥从私有仓库检出源码, 在 GitHub 托管的 Windows 机器上编译并发布到 Releases。

触发编译 (需要仓库写权限): Actions → windows-build → Run workflow, 或

```
gh workflow run windows.yml --repo MakeSomeFakeNews/corewing-desktop-build -f ref=<分支>
```
