import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// 弹窗主体
Rectangle {
    id: panel
    width: 300
    height: 250
    radius: 20
    color: "#2C2F36"
    anchors.centerIn: parent
    scale: 0.8
    opacity: 0

    property int score: 0
    signal restartGame()
    signal backToMenu()

    // 进入动画
    SequentialAnimation on scale {
        running: true
        NumberAnimation { to: 1.05; duration: 200; easing.type: Easing.OutBack }
        NumberAnimation { to: 1.0; duration: 120 }
    }

    SequentialAnimation on opacity {
        running: true
        NumberAnimation { to: 1.0; duration: 200 }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "🎉 恭喜通关！"
            font.pointSize: 30
            font.bold: true
            color: "#FFD54F"
            Layout.topMargin: 30
            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: qsTr("得分：") + score
            color: "#CCCCCC"
            font.pointSize: 20
            Layout.topMargin: 10
            Layout.alignment: Qt.AlignHCenter
        }

        Item { Layout.fillHeight: true }

        // 按钮区域
        RowLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
            spacing: 20

            Button {
                Layout.preferredWidth: 100
                text: "重新开始"
                font.pointSize: 12
                background: Rectangle {
                    radius: 10
                    color: "#FF7043"
                }

                onClicked: restartGame()
            }

            Button {
                Layout.preferredWidth: 100
                text: "返回至菜单"
                font.pointSize: 12
                background: Rectangle {
                    radius: 10
                    color: "#66BB6A"
                }

                onClicked: backToMenu()
            }
        }
    }
}
