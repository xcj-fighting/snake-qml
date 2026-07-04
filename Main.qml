import QtQuick
import QtQuick.Controls

Window {
    width: 1000
    maximumWidth: 1000
    minimumWidth: 1000
    height: 750
    maximumHeight: 750
    minimumHeight: 750
    visible: true
    title: qsTr("贪吃蛇")

    StackView {
        id: stackId
        anchors.fill: parent
        initialItem: homePage
    }

    // 首页
    Component {
        id: homePage
        TitlePage {
            onEnterDiffcultyPage: stackId.push(diffPage)
        }
    }

    // 难度选择界面
    Component {
        id: diffPage
        DifficultyPage {
            onBackRequested: stackId.pop()
            onDiffcultySelected: (speed) => stackId.push(gamePage, { tickInterval: speed })
        }
    }

    // 游戏界面
    Component {
        id: gamePage
        GamePage {
            onBackToTitlePage: {
                stackId.pop(null)
            }
        }
    }
}
