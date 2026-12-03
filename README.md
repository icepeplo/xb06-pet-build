# XB-06 横屏电子宠物 App（云端编译，全程 Windows）

这个工程用 GitHub Actions 的 macOS 云主机编译出一个**未签名的 IPA**，你用 Windows 上的 Sideloadly 签名安装到 iPhone 6 Plus。**不需要 Linux、不需要虚拟机、不需要 DFU，也可以完全不越狱。**

## 一、先拿到 IPA

1. 在 GitHub 网页新建一个 **Private** 空仓库，名字例如 `xb06-pet-build`（不要勾选 Initialize with README）。
2. 把本文件夹里的所有文件上传进去（`.github` 文件夹也要一起上传，GitHub 网页拖整个文件夹即可）。
3. 打开仓库的 **Actions** 标签页，等待 `Build XB-06 IPA` 运行完成（约 1–2 分钟）。
4. 进入那次运行，在最下方 **Artifacts** 处下载 `XB06-unsigned-ipa`，解压得到 `XB06-unsigned.ipa`。

以后想改界面：替换 `Resources/index.html` 后提交，Actions 会重新生成 IPA。

## 二、Windows 端签名安装

1. 安装 **iTunes 官方网页版**（不要从 Microsoft Store 装）：从 https://sideloadly.io/ 页面里的 “Web iTunes 64-bit” 链接下载安装。
2. 下载并安装 **Sideloadly 64-bit**：https://sideloadly.io/ （免费版即可）。
3. 用数据线连接 iPhone 6 Plus，手机上弹窗点 **信任**。
4. 打开 Sideloadly：
   - IPA 栏选择 `XB06-unsigned.ipa`
   - Apple ID 填你自己的免费 Apple ID
   - 点 **Start**
   - 若要求输入 Apple ID 密码，按提示输入（Sideloadly 支持应用专用密码）
5. 手机上：设置 → 通用 → **设备管理 / 描述文件与设备管理** → 点你的 Apple ID → **信任**。
6. 桌面出现 **XB-06** 图标，打开即为全屏横屏电子宠物。

免费 Apple ID 签名的 App 通常 7 天过期；Sideloadly 自带 **auto-refresh 守护进程**，保持后台运行即可自动续签。

## 三、如果你仍然想越狱（可选，同样不用 Linux）

iOS 12.5.7 可用纯 IPA 越狱，二选一：

- **Chimera 1.6.5**（官网明确支持 iOS 12.0–12.5.7，A8 设备可用，带 Sileo 和 CoreTrust 绕过）：
  https://github.com/coolstar/electra-ipas/raw/master/chimera/1.6.5-12.2-12.5.ipa
- **unc0ver 8.1.0**（官网支持 iOS 11.0–14.8）：
  https://unc0ver.dev/downloads/8.1.0/fc07a4f8b3417ef92ebe10440c2fa5a645d0453f/unc0ver_Release_8.1.0.ipa

用 Sideloadly 把越狱 IPA 装上手机，打开点 Jailbreak / Untether 即可。越狱后无需再编译 deb，直接按上面第二节装 XB-06 的 IPA 就行。

> 越狱是半非完美越狱：手机正常重启后需重新打开越狱 App 点一次。当桌面摆件基本不重启，影响很小。
