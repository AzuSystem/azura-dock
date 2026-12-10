import QtQuick
import QtQuick.Controls
import QtQuick.Window

Window {
	id: wifiMenu
	width: 250
	height: 200
	color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
    x: isSpacePresent ? screen.width - width : ( screen.width + window.width ) / 2 - width + 5
    y: isSpacePresent ? screen.height - height : window.y - height - 15

    property bool isSpacePresent: false
    

	Rectangle {
		anchors.fill: parent
		color: "#801E1122"
		border.color: "#20ffffff"
		border.width: 1
		radius: 12

		Row {
			leftPadding: 16
			rightPadding: 16
			spacing: 16

			Rectangle {
				width: 72
				height: 72
				radius: 36
				color: "#33838383"
				border.color: "#20ffffff"
			}

			Column {
				anchors.verticalCenter: parent.verticalCenter

				Text {
					text: "Username"
					color: "white"
					font.pixelSize: 20
					font.weight: Font.Medium
				}

				Text {
					text: "Uptime: 0h"
					color: "white"
					font.pixelSize: 15
					font.weight: Font.Light
					opacity: 0.5
				}
			}
		}

	}
}