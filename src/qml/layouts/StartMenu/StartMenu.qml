import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import QtQuick.Window
import org.kde.layershell 1.0 as LayerShell

Window {
	x: window.x
	y: window.y - height - 15
	width: 550
	height: 570
	visible: true
	color: "transparent"
	title: "Azura Start Menu"
	flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
	id: frontend

    LayerShell.Window.anchors: LayerShell.Window.AnchorBottom | LayerShell.Window.AnchorLeft
    LayerShell.Window.layer: LayerShell.Window.LayerTop
    LayerShell.Window.margins.bottom: window.LayerShell.Window.margins.bottom + window.height + 15 // i spent too long doing the math-
    LayerShell.Window.margins.left: isDockFloating ? ( screen.width - window.width ) / 2 : 15
    
    LayerShell.Window.exclusionZone: -1
    // LayerShell.Window.keyboardInteractivity: LayerShell.Window.KeyboardInteractivityNone

	property int selectedCategoryX: 0
	property int categoryCurrentIndex: 0
	property bool isProfileCardOpen: false
	// property string currentModel: pinnedModel

	property var pinnedModel: backend.getPinnedModel()
	property var allAppsModel: backend.getAllAppsModel()
	property var recentsModel: backend.getRecentsModel()	

	property var mutableModel: 

	Backend { id: backend }

	// function refreshModels() {
	// 	pinnedModel = backend.getPinnedModel()
	// 	allAppsModel = backend.getAllAppsModel()
	// 	recentsModel = backend.getRecentsModel()

	// 	console.log(pinnedModel)

	// 	// switch (categoryCurrentIndex) {
	// 	// 	case 0: mutableModel = JSON.parse(pinnedModel); break;
	// 	// 	case 1: mutableModel = JSON.parse(allAppsModel); break;
	// 	// 	case 2: mutableModel = JSON.parse(recentsModel); break;
	// 	// 	default: mutableModel = JSON.parse(pinnedModel); break;
	// 	// }
	// 	// appList.model = mutableModel;
	// }


	// ListModel {
	// 	id: pinned
	// 	ListElement {
	// 		name: "Arcaea"
	// 		icon: "../../assets/icons/dolphin.svg"
	// 	}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// 	ListElement {}
	// }

	Item {
		id: startMenuFunc


		// oh my days wth is ts, i am sincerely apologise to anyone who has to see this
		// pile of absolute hot ash... my condolences ~ emuchii @ 23:53 Nov 30

		function switchCategory(index, xpos) { // 0 for pinned, 1 for all, 2 for recents
			// if ( index == 0 ) {
			//     selectedCategoryX = pinnedCategoryBtn
			// }

			switch (index) { // why am i being so concise with this-
				case 0:
					// selectedCategoryX = pinnedCategoryBtn.x; animGoLeft.start();
					selectedCategoryX = xpos; animGoLeft.start();
					categoryCurrentIndex = index; mutableModel = pinnedModel; break;
				case 1:
					// selectedCategoryX = allAppsCategoryBtn.x; 
					selectedCategoryX = xpos
					if ( categoryCurrentIndex < 1 ) { animGoRight.start(); } else
					if ( categoryCurrentIndex > 1 ) { animGoLeft.start(); };
					categoryCurrentIndex = index;
					mutableModel = allAppsModel;
					break;
				case 2:
					// selectedCategoryX = recentsCategoryBtn.x; animGoRight.start();
					selectedCategoryX = xpos; animGoRight.start();
					mutableModel = recentsModel; categoryCurrentIndex = index; break;
				default:
					// selectedCategoryX = pinnedCategoryBtn.x; console.log("Azura Start Menu: Strange category given... Switched to pinned instead");
					selectedCategoryX = xpos; console.log("Azura Start Menu: Strange category given... Switched to pinned instead");
					animGoLeft.start(); categoryCurrentIndex = index; mutableModel = pinnedModel; break;    
			}
		}

		function searchApps(term) {
			term = term.toLowerCase().trim() // outta sanitise it first

			console.log(term)

			if ( term === "" ) {
				// mutableModel = JSON.parse(allAppsModel)
				switch (categoryCurrentIndex) {
					case 0: mutableModel = JSON.parse(pinnedModel); break;
					case 1: mutableModel = JSON.parse(allAppsModel); break;
					case 2: mutableModel = JSON.parse(recentsModel); break;
					default: mutableModel = JSON.parse(pinnedModel); break;
				}
				appList.model = mutableModel;

				return
			}


			// current flaw, this doesnt consider the tags that applications set for themselves. this will be sorted.. soon
			mutableModel = JSON.parse(allAppsModel).filter(function(appEntry) {
				return appEntry.name.toLowerCase().includes(term)
			})

			appList.model = mutableModel;
		}
	}

	ProfileCard {}

	Rectangle {
		id: startmenu
		color: "#801E1122"
		width: parent.width
		y: isProfileCardOpen ? parent.height - height : 0
		height: isProfileCardOpen ? ( parent.height / 5 ) * 4 : parent.height
		border.color: "#20ffffff"
		border.width: 1
		radius: 12

		// Behavior on y {
		// 	NumberAnimation {
		// 		duration: 200
		// 		easing: Easing.OutCirc
		// 	}
		// }


		// Behavior on height {
		// 	NumberAnimation {
		// 		duration: 200
		// 		easing: Easing.OutCirc
		// 	}
		// }


		TopBar {}

		CategoryBar { id: categoryBar }

		// Just a mask for a neat fade effect on the scroll list
		Rectangle {
			id: fadeMask
			width: parent.width
			height: parent.height - 50
			y: 50
			visible: false
			
			gradient: Gradient {
				GradientStop { position: 0.00; color: "transparent" }
				GradientStop { position: 0.05; color: "black" }
				GradientStop { position: 0.95; color: "black" }
				GradientStop { position: 1.00; color: "transparent" }
			}
		}  
		Rectangle {
			// width: childrenRect.width
			width: ( startmenu.width / 5 - 8 ) * 5
			height: parent.height - 50 - 50 - 12
			y: 50 + 50 + 12 + 10
			anchors.horizontalCenter: parent.horizontalCenter
			color: "#00ffffff"
			id: itemListContainer

			// Grid

			GridView {
			// Row { // testing purposes
				// width: childrenRect.width
				width: ( startmenu.width / 5 - 8 ) * 5
				id: appList
				// anchors.fill: parent
				// width: childrenRect.width
				height: parent.height
				// height: parent.height
				// spacing: 7
				cellWidth: startmenu.width / 5 - 8
				cellHeight: startmenu.width / 5 - 8
				anchors.horizontalCenter: parent.horizontalCenter
				clip: true

				SequentialAnimation {
					id: animGoLeft

					NumberAnimation {
						target: appList
						property: "anchors.horizontalCenterOffset"
						to: -100
						duration: 200
						easing: Easing.InCirc
					}

					ScriptAction {
						script: {
							appList.model = JSON.parse(mutableModel)
						}
					}

					NumberAnimation {
						target: appList
						property: "anchors.horizontalCenterOffset"
						from: 100
						to: 0
						duration: 200
						easing: Easing.OutCirc
					}                    
				}


				SequentialAnimation {
					id: animGoRight

					NumberAnimation {
						target: appList
						property: "anchors.horizontalCenterOffset"
						to: 100
						duration: 200
						easing: Easing.InCirc
					}

					ScriptAction {
						script: {
							appList.model = JSON.parse(mutableModel)
						}
					}


					NumberAnimation {
						target: appList
						property: "anchors.horizontalCenterOffset"
						from: -100
						to: 0
						duration: 200
						easing: Easing.OutCirc
					}                    
				}                

				// Behavior on anchors.horizontalCenterOffset {
				//     NumberAnimation {
				//         duration: 200
				//         easing: Easing.InCirc
				//     }
				// }

				ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

				model: JSON.parse(pinnedModel)

				delegate: GridIcon {
					animDelay: index * 5
					appName: modelData.name
					iconPath: modelData.icon
					filePath: modelData.path
				}

				layer.enabled: true
				layer.effect: OpacityMask {
					maskSource: fadeMask
				}
			}


		}

		Component.onCompleted: {
			console.log(window.LayerShell.Window.margins.left)
		}
	}
}