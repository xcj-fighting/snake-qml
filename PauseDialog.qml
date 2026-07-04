import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    width: 330
    height: 400
    anchors.centerIn: parent
    color: "#127888"
    border.width: 3
    border.color: "#748380"
    radius: 12

    signal backToMenu()
    signal restartGame()
    signal resumeGame()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30

        // 标题
        Text {
            Layout.topMargin: 0
            Layout.alignment: Qt.AlignHCenter
            text: "游戏已暂停"
            font.pointSize: 30
            color: "#F5A020"
        }

        // 继续游戏
        Button {
            text: "继续游戏"
            font.pointSize: 20
            Layout.preferredWidth: 170
            Layout.preferredHeight: 50
            Layout.topMargin: 20
            Layout.alignment: Qt.AlignHCenter

            onClicked: resumeGame()
        }

        // 重新开始
        Button {
            text: "重新开始"
            font.pointSize: 20
            Layout.preferredWidth: 170
            Layout.preferredHeight: 50
            Layout.alignment: Qt.AlignHCenter

            onClicked: restartGame()
        }

        // 返回主菜单
        Button {
            text: "返回主菜单"
            font.pointSize: 20
            Layout.preferredWidth: 170
            Layout.preferredHeight: 50
            Layout.alignment: Qt.AlignHCenter

            onClicked: backToMenu()
        }

        Item { Layout.fillHeight: true }

    }
}
