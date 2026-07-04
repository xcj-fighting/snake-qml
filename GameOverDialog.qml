import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    width: 420
    height: 320
    visible: false
    anchors.centerIn: parent
    color: "#262626"
    border.color: "#44aaff"
    border.width: 2
    radius: 16

    signal backToMenu()
    signal restartGame()
    property int score: 0
    property int maxScore: 0

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20

        // 标题
        Text {
            text: "游戏结束"
            font.pixelSize: 36
            font.bold: true
            color: "#ff5555"
            Layout.alignment: Qt.AlignHCenter
        }

        // 本次得分
        Text {
            text: "本次得分：" + score
            font.pixelSize: 22
            color: "#ffffff"
            Layout.alignment: Qt.AlignHCenter
        }

        // 历史最高得分
        Text {
            text: "历史最高得分：" + maxScore
            font.pixelSize: 20
            color: "#ffdd44"
            Layout.alignment: Qt.AlignHCenter
        }

        Item { Layout.fillHeight: true }

        // 底部按钮
        RowLayout {
            Layout.alignment: Qt.AlignHCenter

            spacing: 25

            // 重新开始按钮
            Button {
                text: " 重新开始 "
                Layout.preferredWidth: 100
                Layout.preferredHeight: 48
                font.pixelSize: 18

                onClicked: restartGame()
            }

            // 返回主菜单按钮
            Button {
                text: "返回主菜单"
                Layout.preferredWidth: 100
                Layout.preferredHeight: 48
                font.pixelSize: 18

                onClicked: backToMenu()
            }
        }
    }
}
