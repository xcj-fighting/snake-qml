import QtQuick
import QtQuick.Controls

Rectangle {
    color: "beige"

    signal backRequested()
    signal diffcultySelected(int gameSpeed)

    // 返回到主界面按钮
    Button {
        id: backBtn
        x: 30
        y: 30
        text: "返回"
        font.pointSize: 20
        width: 100
        height: 50

        background: Rectangle {
            color: backBtn.down ? "#444444" : (backBtn.hovered ? "#707070" : "#9c9c9c")
            radius: 12
            border.width: 2
            border.color: "#1a6334"
        }

        onClicked: backRequested()
    }

    Column {
        anchors.centerIn: parent
        spacing: 40

        // 简单模式
        Button {
            id: easyBtn
            anchors.horizontalCenter: parent.horizontalCenter
            text: "简单"
            font.pointSize: 30
            width: 200
            height: 100

            background: Rectangle {
                color: easyBtn.down ? "#238b45" : (easyBtn.hovered ? "#41ab5d" : "#74c476")
                radius: 12
                border.width: 2
                border.color: "#1a6334"
            }

            onClicked: diffcultySelected(200)
        }

        // 普通模式
        Button {
            id: normalBtn
            anchors.horizontalCenter: parent.horizontalCenter
            text: "普通"
            font.pointSize: 30
            width: 200
            height: 100

            background: Rectangle {
                color: normalBtn.down ? "#08519c" : (normalBtn.hovered ? "#3182bd" : "#6baed6")
                radius: 12
                border.width: 2
                border.color: "#1a6334"
            }

            onClicked: diffcultySelected(150)
        }

        // 困难模式
        Button {
            id: hardBtn
            anchors.horizontalCenter: parent.horizontalCenter
            text: "困难"
            font.pointSize: 30
            width: 200
            height: 100

            background: Rectangle {
                color: hardBtn.down ? "#8c6d31" : (hardBtn.hovered ? "#bd9e60" : "#e0c48c")
                radius: 12
                border.width: 2
                border.color: "#1a6334"
            }

            onClicked: diffcultySelected(60)
        }
    }
}
