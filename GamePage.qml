import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtCore

Rectangle {
    id: root
    color: "beige"
    focus: true

    signal backToTitlePage()

    property int tickInterval: 150

    // 玩家得分
    property int score: 0
    // 本次玩家历史最高分
    property int maxScore: scoreSettingId.maxScore

    property bool isPaused: false
    property bool isGameOver: false
    property bool isWin: false

    // 蛇相关数据
    property var snake: []
    // 食物
    property var food: ({x: 0, y: 0})
    // 当前方向
    property var direction: ({dx: 1, dy: 0})
    // 下一帧应用方向
    property var nextDirection: ({dx: 1, dy: 0})

    Timer {
        id: gameTimer
        interval: tickInterval
        repeat: true
        onTriggered: {
            tick()
        }
    }

    // 初始化游戏
    function initGame() {
        gameTimer.stop()

        score = 0
        isPaused = false
        isGameOver = false
        isWin = false

        var centerX = Math.floor(gameArea.gridCount / 2)
        var centerY = Math.floor(gameArea.gridCount / 2)
        snake = [
                    {x: centerX, y: centerY},
                    {x: centerX-1, y: centerY},
                    {x: centerX-2, y: centerY},
                ]

        direction = {dx: 1, dy: 0}
        nextDirection = {dx: 1, dy: 0}

        spawnFood()

        gameTimer.start()
    }

    // 游戏暂停
    function pause() {
        isPaused = true
        gameTimer.stop()
    }

    // 继续游戏
    function resume() {
        isPaused = false
        gameTimer.start()
    }

    // 重新开始游戏
    function restart() {
        initGame()
    }

    // 游戏胜利
    function gameWin() {
        gameTimer.stop()
        isWin = true

        // 记录最高分
        if (score > scoreSettingId.maxScore)
            scoreSettingId.maxScore = score
    }

    // 游戏结束
    function gameOver() {
        gameTimer.stop()
        isGameOver = true

        // 记录最高分
        if (score > scoreSettingId.maxScore)
            scoreSettingId.maxScore = score
    }

    // 每步逻辑
    function tick() {
        direction = nextDirection

        var newHead = {
            x: snake[0].x + direction.dx,
            y: snake[0].y + direction.dy
        }

        // 判断是否撞到墙壁
        if (newHead.x < 0 || newHead.x >= gameArea.gridCount || newHead.y < 0 || newHead.y >= gameArea.gridCount) {
            gameOver()
            return
        }

        // 是否有吃到食物
        var willEat = (newHead.x === food.x && newHead.y === food.y);

        // 没吃到：不检查尾巴；吃到：检查全身
        var checkCount = willEat ? snake.length : snake.length - 1
        // 判断是否撞到自身
        for (var i=0;i < checkCount;i++) {
            if (snake[i].x === newHead.x && snake[i].y === newHead.y) {
                gameOver()
                return
            }
        }

        // 必须用 concat() 复制出新数组再整体赋值给 snake。
        // 坑：若写 var newSnake = snake 或直接 unshift/pop 原数组，QML 不会刷新 Repeater。
        var newSnake = snake.concat()
        newSnake.unshift(newHead)
        if (!willEat) newSnake.pop()
        else score += 10
        snake = newSnake

        // 判断是否游戏胜利
        if (snake.length === gameArea.gridCount*gameArea.gridCount) {
            gameWin()
        }

        // 吃到食物则重新生成食物
        if (willEat) spawnFood()
    }

    // 随机生成食物
    function spawnFood() {
        var tries = 0
        while (tries < 1000) {
            var fx = Math.floor(Math.random() * gameArea.gridCount);
            var fy = Math.floor(Math.random() * gameArea.gridCount);
            var onSnake = false;

            for (var i=0;i < snake.length;i++) {
                if (snake[i].x === fx && snake[i].y === fy) {
                    onSnake = true
                }
            }

            if (!onSnake) {
                food = {x: fx, y: fy}
                break;
            }

            tries++
        }
    }

    // 是否方向相反
    function isOpposite(dx, dy) {
        return dx + direction.dx === 0 && dy + direction.dy === 0
    }

    // 设置蛇的方向
    function setDirection(dx, dy) {
        var candidate = { dx: dx, dy: dy }
        if (isOpposite(dx, dy))
            return
        nextDirection = candidate
    }

    // 键盘响应
    Keys.onPressed: function(event) {
        if (isGameOver) return

        // 暂停时过滤键盘响应事件
        if (isPaused) {
            if (event.key === Qt.Key_Escape) {
                resume()
                event.accepted = true
            }
            return
        }

        switch (event.key) {
        case Qt.Key_Up:    setDirection(0, -1); break
        case Qt.Key_Down:  setDirection(0, 1); break
        case Qt.Key_Left:  setDirection(-1, 0); break
        case Qt.Key_Right: setDirection(1, 0); break
        case Qt.Key_Escape: pause(); break
        default: return
        }
        event.accepted = true
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // 游戏区域
        Rectangle {
            id: gameArea
            width: 750
            height: 750
            color: "beige"
            border.width: 3
            border.color: "#2d8f47"

            readonly property int cellSize: 50
            readonly property int gridCount: width / cellSize

            // 垂直网格线
            Repeater{
                model: gameArea.gridCount + 1

                Rectangle {
                    x: (index) * gameArea.cellSize
                    y: 0
                    width: 1
                    height: gameArea.height
                    color: "#333333"
                }
            }

            // 水平网格线
            Repeater{
                model: gameArea.gridCount + 1

                Rectangle {
                    x: 0
                    y: (index) * gameArea.cellSize
                    width: gameArea.width
                    height: 1
                    color: "#333333"
                }
            }

            // 画蛇
            Repeater {
                id: snakeRepeater
                model: snake

                delegate: Rectangle {
                    // index为0是蛇头
                    readonly property bool isHead: index === 0

                    x: modelData.x * gameArea.cellSize + 1
                    y: modelData.y * gameArea.cellSize + 1
                    width: gameArea.cellSize - 2
                    height: gameArea.cellSize - 2
                    radius: width / 2.0
                    color: isHead ? "#238b45" : "#41ab5d"
                }
            }

            // 画食物
            Rectangle {
                x: food.x * gameArea.cellSize + 1
                y: food.y * gameArea.cellSize + 1
                width: gameArea.cellSize - 2
                height: gameArea.cellSize - 2
                radius: width / 2.0
                color: "red"
            }
        }

        // 信息显示区域
        Rectangle {
            id: infoArea
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "beige"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 30
                spacing: 20

                Item { Layout.fillHeight: true }

                Text {
                    text: qsTr("得分：") + score
                    font.pointSize: 30
                    font.bold: true
                    color: "#2c2c2c"
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    text: qsTr("历史最高分：") + maxScore
                    font.pointSize: 20
                    color: "#555555"
                    Layout.alignment: Qt.AlignHCenter
                }

                // 分割线，增强区域层次感
                Rectangle {
                    width: 160
                    height: 1
                    color: "#dcd2bb"
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: 10
                }

                Text {
                    width: 200
                    text: qsTr("移动：↑ ↓ ← →")
                    font.pointSize: 20
                    color: "#888888"
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    width: 200
                    text: qsTr("暂停：ESC")
                    font.pointSize: 20
                    color: "#888888"
                    Layout.alignment: Qt.AlignHCenter
                }

                Item { Layout.fillHeight: true }
            }
        }
    }

    // 游戏暂停窗口
    PauseDialog {
        visible: isPaused

        // 重新开始游戏
        onRestartGame: restart()

        // 回到主菜单
        onBackToMenu: backToTitlePage()

        // 继续游戏
        onResumeGame: resume()
    }

    // 游戏结束窗口
    GameOverDialog {
        visible: isGameOver
        score: root.score
        maxScore: root.maxScore

        // 重新开始游戏
        onRestartGame: initGame()

        // 回到主菜单
        onBackToMenu: backToTitlePage()
    }

    // 游戏通关窗口
    VictoryDialog {
        visible: isWin
        score: root.score

        // 重新开始游戏
        onRestartGame: initGame()

        // 回到主菜单
        onBackToMenu: backToTitlePage()
    }

    Component.onCompleted: {
        initGame()
    }

    // 保存历史最高分
    Settings {
        id: scoreSettingId
        category: "Score"
        property int maxScore: 0
    }
}
