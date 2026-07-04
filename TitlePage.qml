import QtQuick
import QtQuick.Controls

Rectangle {
    color: 'beige'

    signal enterDiffcultyPage()

    Column {
        anchors.centerIn: parent
        spacing: 40

        // 游戏大标题
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("贪吃蛇")
            font.pointSize: 80
            font.bold: true
            color: "black"
        }

        // 开始游戏按钮
        Button {
            id: startGameButtonId
            anchors.horizontalCenter: parent.horizontalCenter
            text: "开始游戏"
            font.pointSize: 30
            width: 200
            height: 100

            background: Rectangle {
                color: startGameButtonId.down ? "#238b45" : (startGameButtonId.hovered ? "#41ab5d" : "#74c476")
                radius: 12
                border.width: 2
                border.color: "#1a6334"
            }

            onClicked: enterDiffcultyPage()
        }

        // 退出游戏按钮
        Button {
            id: exitGameButtonId
            anchors.horizontalCenter: parent.horizontalCenter
            text: "退出游戏"
            font.pointSize: 30
            width: 200
            height: 100

            background: Rectangle {
                color: exitGameButtonId.down ? "#a50f15" : (exitGameButtonId.hovered ? "#de2d26" : "#fb6a4a")
                radius: 12
                border.width: 2
                border.color: "#1a6334"
            }

            onClicked: {
                Qt.quit()
            }
        }
    }
}
