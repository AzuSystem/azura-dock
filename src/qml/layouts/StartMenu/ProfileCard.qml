import QtQuick
import QtQuick.Controls

Rectangle {
	id: profileCard
	width: parent.width
	height: isProfileCardOpen ? parent.height / 5 - 6 : 0
	color: "#801E1122"
	border.color: "#20ffffff"
	border.width: 1
	radius: 12
	clip: true

	Behavior on height {
		NumberAnimation {
			duration: 200
			easing: Easing.OutCirc
		}
	}

	Row {
		leftPadding: 16
		rightPadding: 16
		spacing: 16
		anchors.verticalCenter: parent.verticalCenter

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