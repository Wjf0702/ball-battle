# 大球吃小球 · 安装到手机说明

## 方式一：手机浏览器直接玩（最简单）

1. 把 `ball-battle` 整个文件夹放到手机能访问的位置
2. 用手机浏览器打开 `index.html` 即可

> 推荐：把文件夹上传到任意静态网站托管（GitHub Pages / Vercel / 腾讯云 COS 等），获取链接后在手机浏览器打开。

## 方式二：添加到主屏幕（变成 APP 图标，PWA 方式）

游戏已配置 PWA（manifest.json + Service Worker），支持"添加到主屏幕"：

### Android（Chrome 浏览器）
1. 用 Chrome 打开游戏页面
2. 点击浏览器右上角菜单 ⋮
3. 选择"添加到主屏幕"
4. 桌面会出现"大球吃小球"APP 图标
5. 点击图标即可全屏运行，无浏览器边框

### iOS（Safari 浏览器）
1. 用 Safari 打开游戏页面
2. 点击底部分享按钮 □↑
3. 选择"添加到主屏幕"
4. 桌面出现图标，点击全屏运行

> PWA 方式下游戏支持离线运行（首次加载后缓存）。

## 方式三：打包成 APK 安装包（HBuilder X）

如果需要生成 `.apk` 安装文件：

1. 下载安装 [HBuilder X](https://www.dcloud.io/hbuilderx.html)
2. 新建 → 5+App 项目
3. 把 `ball-battle` 文件夹里的所有文件复制到项目 `www` 目录
4. 双击打开 `manifest.json`，配置应用信息：
   - 应用名称：球球大作战
   - 图标：使用 `icon.svg`（或转成 PNG）
   - 全屏运行：是
5. 菜单 → 发行 → 原生App-云打包
6. 等待打包完成，下载 APK 安装到手机

## 方式四：用 Capacitor 打包（需 Node.js 环境）

```bash
npm install -g @capacitor/cli
npx cap init "球球大作战" "com.ballbattle.app" --web-dir=ball-battle
npx cap add android
npx cap copy
npx cap open android  # 在Android Studio中打开并打包
```

## 文件结构

```
ball-battle/
├── index.html       # 游戏主文件（所有代码）
├── manifest.json    # PWA 应用配置
├── sw.js            # Service Worker（离线缓存）
├── icon.svg         # 应用图标
└── README.md        # 本说明文件
```

## 游戏玩法

- **左下角虚拟摇杆**：控制球球移动方向
- **右下角冲刺按钮**：短时间加速（5秒冷却）
- **吃食物**：地图上随机分布彩色小圆点，吃了变大
- **吞并球球**：比你小 10% 以上的球可以被你吞并（面积守恒）
- **躲避大球**：比你大 10% 以上的球可以吞并你
- **排行榜**：右上角实时显示前 10 名
- **小地图**：右下角显示全局位置

## 相对原 C 代码的改进

| 原代码问题 | 本版本改进 |
|---|---|
| AI 全部追同一个食物 | 每个 AI 独立寻找最近食物 |
| AI 追击只移动 x 方向 | AI 使用速度向量，同时移动 xy |
| AI 不会逃跑 | AI 会感知威胁并逃跑 |
| 球球之间不能互相吞并 | 完整的吞并系统（面积守恒） |
| 无摄像机跟随 | 摄像机平滑跟随 + 动态缩放 |
| 键盘控制 | 手机虚拟摇杆 + 触控 |
| 无排行榜/得分 | 实时排行榜 + 分数系统 |
| 无重生 | 死亡后可重新开始 |
