# snake-qml

Qt 6 + QML 实现的贪吃蛇游戏。

## 环境
- Qt 6.4+
- CMake 3.16+

## 构建
mkdir build && cd build
cmake ..
cmake --build .

## 操作
- ↑↓←→：移动
- ESC：暂停 / 继续
- 首页 → 选难度 → 开始游戏

## 结构
- Main.qml：导航
- GamePage.qml：游戏逻辑
- TitlePage / DifficultyPage：菜单
- GameOverDialog / PauseDialog：弹窗