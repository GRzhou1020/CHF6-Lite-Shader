# [高版本优化] CHF6 Lite v1.0 (Chocapic13's Shaders Edit)

> 基于 **Chocapic13' Shaders V6 Lite** 的优化与重构版本。
> An optimised, reworked build of **Chocapic13' Shaders V6 Lite**.

---

## 中文

### 简介

保留 V6 Lite 的原版观感，重写了渲染管线的组织方式，并把原本写死的常量整理成可调选项。
适合想要「原版 Lite 的味道 + 现代版本可用性 + 少量可调项」的玩家。

### 主要特性

| 特性 | 说明 |
|---|---|
| 观感 | 保留 Chocapic13 V6 Lite 的原始色调与光照风格 |
| 代码结构 | gbuffer 实现收敛到 lib/，各 program 只做薄封装，便于维护 |
| 体积光 | 质量 / 长度 / 强度三项可调，光束会被**云层遮挡** |
| 镜头光晕 | 遮挡判定改为 9 点采样，太阳被遮挡时**平滑渐隐**并缩小，不再闪烁 |
| 太阳光晕 | 独立强度选项，随遮挡变化 |
| 水下 | 水下雾浓度、水下环境光可调 |
| 光源颜色 | 方块光源与手持光源均可用 **RGB 三通道**分别调节 |
| 预设 | 低 / 中 / 高 / 电影感 四档一键切换 |
| 本地化 | 完整简体中文 + 英文，含每项说明的悬停提示 |
| 兼容 | 下界（world-1）与末地（world1）有独立简化管线 |

### 环境需求

| 项目 | 要求 |
|---|---|
| 光影加载器 | **Iris**（推荐）或 OptiFine |
| 已测试 | Minecraft **26.3** + Iris **1.11.7** + Sodium |
| 未测试 | 更早的版本、OptiFine 全版本 |

### 安装

1. 安装 Iris（Fabric 或 NeoForge）
2. 把 zip 放进 .minecraft/shaderpacks/
3. 游戏内：**选项 → 视频设置 → 光影包**，选择本包

### 设置界面

| 页面 | 内容 |
|---|---|
| 关于 | 作者、来源与授权说明（悬停查看） |
| 画面 | 基础环境光、水下环境光、水下雾浓度、太阳光晕、体积光（质量/长度/强度）、附魔光效强度、镜头光晕（开关/强度）、暗角（开关/强度） |
| 光源 | 方块光源（亮度 + 红/绿/蓝）、手持光源（亮度 + 红/绿/蓝） |
| 阴影 | 阴影分辨率、阴影距离（按区块，4~16 区块） |
| 后处理 | 曝光、对比度、饱和度、自然饱和度、锐化（开关/强度） |
| 地形 | 植被摆动 |
| 兼容性 | 水下 FOV 修正（仅旧版本需要） |

### 预设

| 预设 | 植被摆动 | 体积光 | 阴影 | 其他 |
|---|---|---|---|---|
| 低 | 关 | 质量低 | 512 / 4 区块 | 镜头光晕关 |
| 中 | 开 | 质量中 | 1024 / 8 区块 | 原始观感 |
| 高 | 开 | 质量高 | 2048 / 16 区块 | — |
| 电影感 | 开 | 质量高、长光束 | 4096 / 16 区块 | 强光晕、强暗角、曝光 1.5 |

### 性能建议

- 显存紧张时优先降 **阴影分辨率**，其次降 **阴影距离**
- 「体积光质量=高」约为中档的 7 倍开销
- 关闭 **镜头光晕** 可省约 50 次三角函数运算/像素
- 关闭 **锐化** 可省 4 次邻域采样

### 已知问题

- 快速反复重载光影可能导致 GPU 掉驱动（与本包无关，是重载频率问题）
- 仅在 26.3 上完整验证

---

## English

### About

Keeps the original V6 Lite look, reorganises the pipeline and turns hard-coded
constants into adjustable options.

### Features

- Original Chocapic13 V6 Lite colour and lighting
- Shared gbuffer implementation in lib/, thin per-program wrappers
- Volumetric light: quality / length / strength, **occluded by clouds**
- Lens flare: 9-tap occlusion, fades and shrinks smoothly instead of flickering
- Sun glow with its own strength option, reacts to occlusion
- Underwater fog density and ambient
- RGB light colour for block light and held light
- Four presets: Low / Medium / High / Cinematic
- Full Simplified Chinese and English localisation with tooltips

### Requirements

- **Iris** (recommended) or OptiFine
- Tested on Minecraft **26.3** + Iris **1.11.7** + Sodium

### Install

1. Install Iris
2. Drop the zip into .minecraft/shaderpacks/
3. Options → Video Settings → Shader Packs

---

## License / 授权

This pack is a modified version of Chocapic13' Shaders and follows the author's
rules **verbatim**. The full text is reproduced below and is also shipped as
LICENSE.txt inside the pack.

!! DO NOT REMOVE !! !! DO NOT REMOVE !!

This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !! !! DO NOT REMOVE !!


Sharing and modification rules

Sharing a modified version of my shaders:
-You are not allowed to claim any of the code included varying "Chocapic13' shaders" as your own
-You can share a modified version of my shaders if you respect the following title scheme : " -Name of the shaderpack- (Chocapic13' Shaders edit) "
-You cannot use any monetizing links
-The rules of modification and sharing have to be same as the one here (copy paste all these rules varying your post), you cannot make your own rules
-I have to be clearly credited
-You cannot use any version older than "Chocapic13' Shaders V4" as a base, however you can modify older versions for personal use
-Common sense : if you want a feature from another shaderpack or want to use a piece of code found on the web, make sure the code is open source. varying doubt ask the creator.
-Common sense #2 : share your modification only if you think it adds something really useful to the shaderpack(not only 2-3 constants changed)


Special level of permission; with written permission from Chocapic13, if you think your shaderpack is an huge modification from the original (code wise, the look/performance is not taken varying account):
-Allows to use monetizing links
-Allows to create your own sharing rules
-Shaderpack name can be chosen
-Listed on Chocapic13' shaders official thread
-Chocapic13 still have to be clearly credited


Using this shaderpack varying a video or a picture:
-You are allowed to use this shaderpack for screenshots and videos if you give the shaderpack name varying the description/message
-You are allowed to use this shaderpack varying monetized videos if you respect the rule above.


Minecraft website:
-The download link must redirect to the link given varying the shaderpack's official thread
-You are not allowed to add any monetizing link to the shaderpack download

If you are not sure about what you are allowed to do or not, PM Chocapic13 on http://www.minecraftforum.net/
Not respecting these rules can and will result varying a request of thread/download shutdown to the host/administrator, with or without warning. Intellectual property stealing is punished by law.

---

## Credits / 致谢

| 项目 | 说明 |
|---|---|
| **Chocapic13** | 原始光影 Chocapic13' Shaders V6 Lite，本包的基础 |
| **MakeUp Ultra Fast** (LGPL-3.0) | 方块 ID 分类思路（用于植被摆动分组）参考了其 Block.properties |
| Iris / Sodium | 加载器与渲染优化 |