# Ball Battle · 大球吃小球（网页版）

一个用原生 JavaScript 写的单文件网页游戏：吃掉食物变大，吞并比你小的球，避免撞上刺球和比自己大的对手。

**线上试玩**：https://<你的用户名>.github.io/ball-battle/

## 玩法

- 吃食物成长，体积大于对手时可以吞并对方
- **分身 / 分裂**：把自己拆成多个球，用于追击和逃跑
- **刺球、病毒**：大球无法穿过，小球穿过会分裂
- **AI 对手**：场上由若干人机球行为驱动，会追小球、躲大球
- 虚拟摇杆操作，同时支持鼠标与键盘

## 技术实现

- 单文件 `index.html`（约 80KB），原生 HTML/CSS/JS + Canvas 渲染，**零第三方依赖、零外部资源请求**
- 游戏主循环、碰撞检测、AI 行为、摄像机跟随缩放全部手写
- PWA：`manifest.json` + `sw.js`，可添加到手机桌面全屏运行
- Android 端用 WebView 套壳（`MainActivity.java`），打包成 APK

## 目录结构

```
app/src/main/assets/www/     网页游戏本体（index.html 全部逻辑）
app/src/main/java/...        WebView 容器
docs/                        GitHub Pages 发布目录（与 www 内容一致）
```

## 本地运行

直接双击 `docs/index.html`，或起一个静态服务：

```bash
cd docs && python -m http.server 8000
```

## 构建 APK

用 Android Studio 打开工程直接 Build，或补上 `gradle/wrapper/gradle-wrapper.jar` 后执行：

```bash
./gradlew assembleDebug
```

产物在 `app/build/outputs/apk/debug/`。

## 说明

个人练习项目，玩法致敬大球吃小球的经典玩法；代码、美术资源均为自制，与任何商业游戏及其发行商无关，非商业用途。
