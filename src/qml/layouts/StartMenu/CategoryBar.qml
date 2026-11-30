import QtQuick
import QtQuick.Controls

Rectangle {
	width: 335
	height: 50
	color: "#0Affffff"
	x: ( parent.width / 2 ) - ( width / 2 )
	y: height + 12
	radius: 50

	Rectangle {
		// id: selectOverlay
		// width: 103
		height: appCategories.height - appCategories.bottomPadding * 2
		color: "#52686868"
		radius: appCategories.height / 2
		anchors.verticalCenter: parent.verticalCenter
		x: ( selectedCategoryX - 1 ) + 8
		// width: 103 + selectedCategoryX
		width: 103

		Behavior on x {
			SequentialAnimation {
				PauseAnimation { duration: 50 }
				NumberAnimation { 
					duration: 250; 
					easing.type: Easing.OutQuart 
				}
			}
		}

	}

	Rectangle {
		id: selectOverlay
		// width: 103
		height: appCategories.height - appCategories.bottomPadding * 2
		color: "#26D463F6"
		radius: appCategories.height / 2
		anchors.verticalCenter: parent.verticalCenter
		x: ( selectedCategoryX - 1 ) + 8
		// width: 103 + selectedCategoryX
		width: 103

		Behavior on x {
			NumberAnimation { duration: 250; easing.type: Easing.OutQuart }
		}

		// Behavior on x {
		//     SequentialAnimation {

		//         NumberAnimation { 
		//             duration: 250; 
		//             easing.type: Easing.OutQuart 
		//         }
		//     }
		// }
		// Behavior on width {
		//     NumberAnimation { 
		//         duration: 250
		//         easing.type: Easing.OutQuart
		//         onRunningChanged: if (!running) {
		//                 selectOverlay.width = selectOverlay.width -  103 // Snaps back to a base width
		//             }
		//         }
		// }

	}

	Row {
		id: appCategories
		anchors.centerIn: parent
		width: parent.width - ( 8 * 2 )

		padding: 0
		topPadding: 8
		bottomPadding: 8
		spacing: 5
		// width: childrenRect.width
		height: parent.height

		Button {
			width: 103
			height: parent.height - parent.bottomPadding * 2

			background: Rectangle { color: "#00ffffff" }

			id: pinnedCategoryBtn

			Row {
				anchors.centerIn: parent
				spacing: 5

				Image {
					// color: "#ffffffff"
					source: "../../assets/icons/pin.svg"
					width: 20
					height: 20
				}

				Text {
					text: "Pinned"
					color: "#ffffffff"
					font.pixelSize: 15
					font.weight: Font.Medium
					anchors.verticalCenter: parent.verticalCenter

				}
			}

			MouseArea {
				anchors.fill: parent
				onClicked: startMenuFunc.switchCategory(0, parent.x);
			}
		}
		Button {
			width: 103
			height: parent.height - parent.bottomPadding * 2

			background: Rectangle { color: "#00ffffff" }

			id: allAppsCategoryBtn

			Row {
				anchors.centerIn: parent
				spacing: 5

				Image {
					// color: "#ffffffff"
					source: "../../assets/icons/apps.svg"
					width: 20
					height: 20
				}

				Text {
					text: "All Apps"
					color: "#ffffffff"
					font.pixelSize: 15
					font.weight: Font.Medium
					anchors.verticalCenter: parent.verticalCenter

				}
			}

			MouseArea {
				anchors.fill: parent
				onClicked: startMenuFunc.switchCategory(1, parent.x);
			}
		}
		Button {
			width: 103
			height: parent.height - parent.bottomPadding * 2

			background: Rectangle { color: "#00ffffff" }

			id: recentsCategoryBtn

			Row {
				anchors.centerIn: parent
				spacing: 5

				Image {
					// color: "#ffffffff"
					source: "../../assets/icons/refresh.svg"
					width: 20
					height: 20
				}

				Text {
					text: "Recents"
					color: "#ffffffff"
					font.pixelSize: 15
					font.weight: Font.Medium
					anchors.verticalCenter: parent.verticalCenter

				}
			}

			MouseArea {
				anchors.fill: parent
				onClicked: startMenuFunc.switchCategory(2, parent.x);
			}
		}
	}
}