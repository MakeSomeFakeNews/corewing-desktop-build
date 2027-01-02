# CoreWing

CoreWing 调参 App 的安装包: 电脑版 (Windows) 和安卓版。

## 下载

<!-- downloads:start -->
- **Windows** (Windows 10 / 11, 64 位): [CoreWing-2.2.0-1865-windows-x64-setup.exe](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1865-win.50/CoreWing-2.2.0-1865-windows-x64-setup.exe) — 2.2.0 (1865), 2027-01-02
- **Android** (安卓手机 / 平板, arm64): [CoreWing-android-arm64.apk](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-android.2/CoreWing-android-arm64.apk) — 2.1.16 (#2), 2026-12-08
<!-- downloads:end -->

文件名里带版本号和构建号 (如 `CoreWing-2.1.19-1836-windows-x64-setup.exe`), 每个构建的下载地址各不相同。Windows 版每个构建同时提供安装包 (`-setup.exe`) 和免安装的 zip, 都在对应的 [Release](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases) 里。

## 历史版本

<!-- history:start -->
| 日期 | 平台 | 版本 | 下载 | 更新内容 |
| --- | --- | --- | --- | --- |
| 2027-01-02 | Windows | 2.2.0 (1865) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1865-win.50/CoreWing-2.2.0-1865-windows-x64-setup.exe) | FPV 模拟器的飞行物理重写，手感更接近真机（失速、侧风、阵风、螺旋桨扭矩等）<br>已有的 INAV 模拟飞机需要恢复出厂参数，才能用上按新手感重算的增益<br>蓝牙搜不到高频头时，提示用本 App 升级到 ELRS 4.x<br>USB 连接遥控器时，说明 CH9 之后的通道只有开和关，并能识别遥控器的高级模式<br>地形高程换用更精细的数据，3D 地面、离线区域和航线检查共用 |
| 2027-01-01 | Windows | 2.2.0 (1864) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1864-win.49/CoreWing-2.2.0-1864-windows-x64-setup.exe) | 修复双发飞机模拟电机停转时只停一边的问题<br>飞行画面里能看到襟翼和双发<br>修复舵机速度选 0.12 秒不生效、没有信号的输出口点回中会打到底的问题<br>修复拖动设置时模拟飞机清单可能丢失的问题 |
| 2027-01-01 | Windows | 2.2.0 (1863) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1863-win.48/CoreWing-2.2.0-1863-windows-x64-setup.exe) | 工具箱新增 FPV 模拟器入口<br>模拟器可以自己配舵机接线：3D 预览舵面动作，接错了直接提示，可一键恢复<br>模拟器新增舵机行程、中位、速度设置，以及襟翼和双发<br>修复 ArduPilot 使用高清图传预设时 OSD 挤到右边的问题 |
| 2027-01-01 | Windows | 2.2.0 (1862) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1862-win.47/CoreWing-2.2.0-1862-windows-x64-setup.exe) | 模拟器新增镜头云台，可用遥控器开关切换第一视角 / 机外跟随<br>蓝牙摇杆改用 ELRS 原始通道，不用配对，16 个通道全部可用（需要支持该功能的 ELRS 固件）<br>修复 INAV 修改 OSD 画幅后飞行时位置错乱的问题<br>修复点击画面后 Esc / 空格失效的问题 |
| 2027-01-01 | Windows | 2.2.0 (1861) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1861-win.46/CoreWing-2.2.0-1861-windows-x64-setup.exe) | 新增固定翼 FPV 模拟器：真固件 + 3D 地图，支持 EdgeTX USB 摇杆和 ELRS 蓝牙摇杆<br>新增体验模式：不接飞控也能体验调参和遥测<br>3D 视图画面更清晰、更流畅，绕圈飞行不再重复加载地面 |
| 2027-01-01 | Windows | 2.2.0 (1860) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1860-win.45/CoreWing-2.2.0-1860-windows-x64-setup.exe) | 修复参数编辑窗口打开时断线重连，点应用会报错、改动丢失的问题<br>修复自动重连期间认不出当前设备的问题 |
| 2026-12-30 | Windows | 2.2.0 (1859) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1859-win.44/CoreWing-2.2.0-1859-windows-x64-setup.exe) | 3D 视图更省电，长时间使用发热更低<br>飞机盘旋时不再反复加载同一片地形<br>3D 加载进度显示更稳定 |
| 2026-12-30 | Windows | 2.2.0 (1858) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1858-win.43/CoreWing-2.2.0-1858-windows-x64-setup.exe) | 2D 和 3D 视图切换更自然，画面衔接流畅<br>2D 地图的飞机图标与 3D 机型一致<br>切换到 3D 时影像更清晰，不再闪现加载进度 |
| 2026-12-30 | Windows | 2.2.0 (1857) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.2.0-1857-win.42/CoreWing-2.2.0-1857-windows-x64-setup.exe) | 全新自研 2D 地图：移动、缩放更流畅，飞机和镜头平滑移动<br>智能跟随：飞得越快视野越大；锁定时可切换正北朝上 / 航向朝上<br>地图测距；飞机飞出画面时指示方向<br>3D 视图加载更快，并显示加载进度；新增虚拟地形 |
| 2026-12-29 | Windows | 2.1.22 (1856) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.22-1856-win.41/CoreWing-2.1.22-1856-windows-x64-setup.exe) | 修复滚动到头回弹时画面抖动 |
| 2026-12-29 | Windows | 2.1.22 (1855) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.22-1855-win.40/CoreWing-2.1.22-1855-windows-x64-setup.exe) | 黑匣子分析支持直接从飞控下载日志（INAV / Betaflight / Rotorflight） |
| 2026-12-29 | Windows | 2.1.22 (1854) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.22-1854-win.39/CoreWing-2.1.22-1854-windows-x64-setup.exe) | iNav / Betaflight 调参新增开关向导、一键返航、一键修复和 OSD 模板<br>iNav / Betaflight 调参页切页淡入、统一滑块<br>可以从其他应用直接打开飞行日志（tlog / bin / log / ulg / cwlog），双击即进回放<br>设备列表支持批量删除<br>写进飞控的名称只能输入英文、数字和符号<br>Betaflight 模式 / 调整页的实时通道值不再挡住滑块 |
| 2026-12-27 | Windows | 2.1.22 (1853) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.22-1853-win.38/CoreWing-2.1.22-1853-windows-x64-setup.exe) | 工具功能页重做：刷写、计算器、找机、Remote ID、离线地图、日志列表、语音播报<br>飞行视频等房屋加载齐再出画面<br>地图下载断线后会自动重试 |
| 2026-12-27 | Windows | 2.1.22 (1852) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.22-1852-win.37/CoreWing-2.1.22-1852-windows-x64-setup.exe) | 3D 视图显示房屋：屋顶取卫星图颜色，玻璃幕墙、坡屋顶<br>离线地图区域会一并缓存 3D 用的地形和房屋<br>ArduPilot 飞行数据页平板 / 电脑版重做<br>飞行视频按解锁和垂起状态转动螺旋桨 |
| 2026-12-25 | Windows | 2.1.21 (1851) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.21-1851-win.36/CoreWing-2.1.21-1851-windows-x64-setup.exe) | 引导页、电脑版设备页和「我的」页重做<br>输入弹窗样式统一<br>地图新增谷歌卫星图源<br>3D 视图识别固定翼布局，新增 T 尾 / V 尾模型，尾翼舵面可动 |
| 2026-12-25 | Windows | 2.1.21 (1850) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.21-1850-win.35/CoreWing-2.1.21-1850-windows-x64-setup.exe) | 电脑版可自动发现局域网内的 TCP / UDP 设备<br>Windows 版支持蓝牙连接<br>3D 视图按机型显示模型：垂起会随飞行阶段变化，新增无人车模型 |
| 2026-12-25 | Windows | 2.1.21 (1849) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.21-1849-win.34/CoreWing-2.1.21-1849-windows-x64-setup.exe) | Windows 版支持生成「飞行视频」：在日志回放里一键把飞行生成 3D 短片<br>飞行视频的设置和字幕显示优化 |
| 2026-12-25 | Windows | 2.1.21 (1848) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.21-1848-win.33/CoreWing-2.1.21-1848-windows-x64-setup.exe) | 日志回放新增「飞行视频」：一键把飞行生成 3D 短片<br>日志回放支持导入日志，包括 ArduPilot（.bin / .log）和 PX4（.ulg）机载日志<br>CoreWing 无线固件升级时可选择固件类型 |
| 2026-12-25 | Windows | 2.1.20 (1847) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.20-1847-win.32/CoreWing-2.1.20-1847-windows-x64-setup.exe) | 遥测页全新布局，与日志回放统一<br>航线规划页全新布局<br>日志回放重做成全屏地图的复盘界面<br>飞行日志分析：图表数值框、数据表筛选、消息搜索<br>模拟图传扫台更准 |
| 2026-12-25 | Windows | 2.1.20 (1846) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.20-1846-win.31/CoreWing-2.1.20-1846-windows-x64-setup.exe) | 新增 ArduPilot / PX4 飞行日志分析工具：曲线、FFT 频谱、自动体检，可导出 KML / GPX / Matlab<br>黑匣子分析界面整体优化，布局随窗口大小自适应<br>模拟图传接收机拔掉网卡后重新插上会自动重连<br>蓝牙连接更稳定：断线和写入失败会立即提示<br>设备功能与设备识别逻辑整理 |
| 2026-12-24 | Windows | 2.1.20 (1845) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.20-1845-win.30/CoreWing-2.1.20-1845-windows-x64-setup.exe) | Betaflight：传感器页新增机身对齐向导和完整磁力计校准<br>Betaflight：切换页面时提示未保存的改动，电机测试时按任意键停止<br>Betaflight：同步上游最新调参界面（OSD、图传、LED、失控保护、PID 等）<br>iNav：完善 10.x 固件支持（PID 调参、调整功能、黑匣子速率）<br>iNav：航线规划增加航段计算和路线警告 |
| 2026-12-24 | Windows | 2.1.20 (1844) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.20-1844-win.29/CoreWing-2.1.20-1844-windows-x64-setup.exe) | 新增应用内更新：有新版本时直接下载安装包并启动安装，不再跳转浏览器<br>修复参数编辑弹窗打开期间列表刷新后，点应用 / 取消报错<br>修复离开烧录页后串口扫描没有立即停止 |
| 2026-12-23 | Windows | 2.1.20 (1843) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.20-1843-win.28/CoreWing-2.1.20-1843-windows-x64-setup.exe) | 版本号升级到 2.1.20，功能与 2.1.19 (1842) 相同 |
| 2026-12-23 | Windows | 2.1.19 (1842) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.19-1842-win.27/CoreWing-2.1.19-1842-windows-x64-setup.exe) | 修复离开烧录页后仍每秒扫描串口 |
| 2026-12-23 | Windows | 2.1.19 (1841) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.19-1841-win.26/CoreWing-2.1.19-1841-windows-x64-setup.exe) | 3D 视图跟随飞机时拖动改为临时环视，松手 3 秒后自动回正；航点图标与飞机重叠时变半透明<br>设备详情页显示飞控固件 / 版本 / 机名<br>飞行日志改为本地备份；日志回放跳转更快，CRSF 日志跳转后轨迹与航程不再累加<br>调参页面装载更快，HUD / 传感器曲线更流畅<br>修复 iNav 保存误报成功、装载失败后页面卡住<br>修复 ArduPilot 参数导入在断线 / 重启时不停下<br>修复 ELRS / Sirius 刷写：离开页面不再继续上传，刷写前核对芯片，取消立即生效<br>修复超宽视频流被左右裁切 |
| 2026-12-22 | Windows | 2.1.19 (1839) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.19-1839-win.25/CoreWing-2.1.19-1839-windows-x64-setup.exe) | 新增 Windows 安装包（推荐）：开始菜单 / 桌面快捷方式，新版本直接覆盖升级；仍提供免安装 zip<br>内置 VC++ 运行库，未安装运行库的电脑也能直接启动 |
| 2026-12-22 | Windows | 2.1.19 (1835) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.19-1835-win.23/CoreWing-2.1.19-1835-windows-x64-setup.exe) | 新增 3D 视图：日志回放和实时遥测可切换到 3D 地形（左键平移、右键 / 中键旋转、滚轮朝指针缩放）；ArduPilot / PX4 航线规划可在 3D 里选航点、拖动改高度；固定翼 / 垂起显示飞翼、旋翼机显示穿越机，解锁后螺旋桨转动<br>机型、舵面、磁力计 3D 预览改为原生渲染，打开更快（Windows 不再依赖系统浏览器组件）<br>iNav / Betaflight 新增「飞前检查」：说明无法解锁的原因并体检配置<br>航线规划新增 VTOL 起飞 / 降落<br>模拟图传更换解码器，画面更稳定；新增图传伴音，可切 4:3 / 16:9<br>遥测页布局统一，地图拖动退出跟随、缩放不退出<br>地图默认自动缓存，离线缓存不再限容量<br>飞行日志在 4 颗星或解锁后开始录制<br>ELRS / Sirius USB 烧录更稳定；OpenIPC 显示链路状态，配置改为弹窗编辑<br>修复输入框（如 UDP / TCP 主机地址）显示为灰块<br>修复模拟图传在电脑上不会切换到 USB 3、拔掉网卡没有提示<br>修复 Rotorflight 离开电机测试时停转指令可能发不出<br>修复工具页窗口较矮时搜索框丢失焦点 |
| 2026-12-22 | Windows | 2.1.19 (1833) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.19-1833-win.22/CoreWing-2.1.19-1833-windows-x64.zip) | 新增 3D 视图：日志回放和实时遥测可切换到 3D 地形视图<br>航线规划支持 3D 航点预览，2D / 3D 切换时保留轨迹<br>航线规划新增 VTOL 起飞 / 降落航线工具（垂直起降固定翼）<br>模拟图传接收更换解码器，画面更稳定；新增图传伴音<br>地图离线缓存取消容量上限<br>修复工具页在窗口较矮时搜索框丢失焦点 |
| 2026-12-21 | Windows | 2.1.18 (1829) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.18-1829-win.21/CoreWing-2.1.18-1829-windows-x64.zip) | 修复电脑版输入框（如 UDP / TCP 连接的主机地址）显示为灰块的问题<br>遥测页统一布局：ArduPilot/PX4、iNav/Betaflight、CRSF 三类遥测页的浮层位置与地图行为保持一致<br>遥测地图手势优化：单指拖动退出跟随，缩放不再退出跟随并自动重新居中<br>地图瓦片自动缓存默认开启 |
| 2026-12-21 | Windows | 2.1.18 (1828) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.18-1828-win.20/CoreWing-2.1.18-1828-windows-x64.zip) | 遥测页统一布局：ArduPilot/PX4、iNav/Betaflight、CRSF 三类遥测页的浮层位置与地图行为保持一致<br>遥测地图手势优化：单指拖动退出跟随，缩放不再退出跟随并自动重新居中<br>地图瓦片自动缓存默认开启<br>电脑版导出文件选择目录更稳定<br>依赖库升级 |
| 2026-12-08 | Windows | 2.1.17 (1815) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.17-1815-win.15/CoreWing-2.1.17-1815-windows-x64.zip) | 安装包文件名带上版本号和构建号 |
| 2026-12-08 | Android | 2.1.16 (#2) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-android.2/CoreWing-android-arm64.apk) | 首个通过自动构建发布的安卓安装包 |
| 2026-12-08 | Windows | 2.1.16 (#14) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.14/CoreWing-windows-x64.zip) | 修复航线保存后再打开 / 导入失败<br>地图支持鼠标滚轮缩放<br>修复写入参数并重启后卡在读取参数<br>修复飞控断电重连后可能识别不到飞控<br>页面切换改为直接切换, 并去掉每秒一次的界面卡顿 |
| 2026-12-07 | Windows | 2.1.16 (#13) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.13/CoreWing-windows-x64.zip) | ArduPilot 舵机 / 通道 / 模式配置统一为与串口设置相同的表格<br>故障保护等卡片式页面排版放宽 |
| 2026-12-07 | Windows | 2.1.16 (#12) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.12/CoreWing-windows-x64.zip) | 遥测界面改回与手机版相同的布局 |
| 2026-12-07 | Windows | 2.1.16 (#11) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.11/CoreWing-windows-x64.zip) | 分享文件改为"另存为"<br>iNav / Betaflight / Rotorflight 调参侧栏默认展开<br>ArduPilot 飞行数据页改为仪表盘布局, 舵机 / 通道配置改为表格 |
| 2026-12-07 | Windows | 2.1.16 (#10) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.10/CoreWing-windows-x64.zip) | 输入框改为直接在原处编辑, 单个数值的输入改为小弹窗 (回车确定, Esc 取消) |
| 2026-12-07 | Windows | 2.1.16 (#9) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.9/CoreWing-windows-x64.zip) | 3D 机型预览可以显示了<br>页面切换改为淡入, 减轻卡顿<br>ArduPilot 调参页适配电脑屏幕: 串口设置改为表格, 飞行数据重排, 卡片按窗口宽度分列 |
| 2026-12-07 | Windows | 2.1.16 (#7) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.7/CoreWing-windows-x64.zip) | 修复串口能识别到但连接后无法通信的问题 |
| 2026-12-05 | Windows | 2.1.16 (#5) | [下载](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases/download/v2.1.16-win.5/CoreWing-windows-x64.zip) | 首个 Windows 版本: 电脑版界面 (左侧导航, 首页 / 设备 / 工具 / 我的)<br>支持串口 / UDP / TCP 连接飞控, 图传与 OpenIPC, 飞控固件烧录 |
<!-- history:end -->

全部版本见 [Releases](https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases)。

## 使用

### Windows

1. 系统要求: Windows 10 / 11, 64 位。
2. 安装版 (推荐): 运行 `CoreWing-<版本>-<构建号>-windows-x64-setup.exe`, 默认装到当前用户 (不需要管理员), 安装时也可以选"为所有用户安装"。之后从开始菜单或桌面图标打开。升级时直接运行新的安装包覆盖安装, 设置和数据保留; 卸载在"设置 → 应用"里。
3. 免安装版: 解压 zip, 运行 `CoreWing\CoreWing.exe` (整个文件夹要放在一起, 不要只拷出 exe)。
4. 程序未签名, 首次运行 (安装包或 exe) 如被 SmartScreen 拦截, 点"更多信息 → 仍要运行"。

驱动:

- 串口连接飞控: 一般免驱; 个别 USB 转串口芯片 (CP210x / CH340) 需要装各自的驱动。
- 飞控固件烧录 (DFU 模式) 和 OpenIPC 网卡: 需要先用 [Zadig](https://zadig.akeo.ie/) 给设备装 WinUSB 驱动, 否则能看到设备但打不开。

### Android

1. 系统要求: arm64 的安卓手机 / 平板。
2. 下载 apk 后直接安装 (需要允许安装来自浏览器 / 文件管理器的应用)。
3. 已装有应用商店版本时, 签名不同会提示无法覆盖安装, 需要先卸载原来的版本。

## 关于本仓库

本仓库只负责编译, 不包含应用源码: 工作流用只读部署密钥从私有仓库检出源码, 在 GitHub 托管的机器上编译并发布到 Releases; 上面的下载链接和历史版本由工作流在每次发布后自动更新。

触发编译 (需要仓库写权限): Actions → windows-build / android-build → Run workflow, 或

```
gh workflow run windows.yml --repo MakeSomeFakeNews/corewing-desktop-build -f ref=<分支> -f notes=$'第一条更新内容\n第二条更新内容'
gh workflow run android.yml --repo MakeSomeFakeNews/corewing-desktop-build -f ref=<分支> -f notes=$'第一条更新内容\n第二条更新内容'
```

`notes` 一行一条, 会写进该版本的发布说明和上面的历史版本表。
