# snake-qml

基于 **Qt 6 + QML** 实现的经典贪吃蛇小游戏。

![游戏演示](game.gif)

## 功能

- 首页、难度选择、游戏主界面
- 三种难度（简单 / 普通 / 困难）
- 得分与历史最高分（本地持久化）
- 暂停、失败、通关弹窗

## 环境

- Qt 6.4+
- CMake 3.16+
- 支持 C++17 的编译器

## 构建

```bash
mkdir build
cd build
cmake ..
cmake --build .
```

Windows 下也可使用 Qt Creator 打开 `CMakeLists.txt` 直接构建运行。

## 操作

| 按键 | 功能 |
|------|------|
| ↑ ↓ ← → | 移动 |
| ESC | 暂停 / 继续 |

流程：首页 → 选择难度 → 开始游戏

## 项目结构

| 文件 | 说明 |
|------|------|
| `Main.qml` | 主窗口与 StackView 导航 |
| `TitlePage.qml` | 首页 |
| `DifficultyPage.qml` | 难度选择 |
| `GamePage.qml` | 游戏逻辑与界面 |
| `PauseDialog.qml` | 暂停弹窗 |
| `GameOverDialog.qml` | 失败弹窗 |
| `VictoryDialog.qml` | 通关弹窗 |

## License

见 [LICENSE](LICENSE) 文件。
