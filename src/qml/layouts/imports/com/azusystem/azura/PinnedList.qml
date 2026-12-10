import QtQuick

// THIS IS A DUMMY BACKEND! DO NOT USE IN PRODUCTION-

Item {
	property var pinnedModel: '
		[
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Higurashi no naku koro ni",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			}
		]'

	property var allAppsModel: '
		[
			{
				"name": "Phigros",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Katawa Shoujo",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "yes",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Arcaea",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "JA Sensei",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Takoboto Dictionary",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Jisho",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Anki",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "yomu yomu",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "NicoDouga",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Higurashi Again",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			}

		]'

	property var recentsModel: '
		[
			{
				"name": "JA Sensei",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Takoboto Dictionary",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Jisho",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Anki",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "yomu yomu",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "NicoDouga",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Higurashi Again",
				"icon": "../../assets/icons/dolphin.svg",
				"path": ""
			}

		]'

	property var pinnedDockModel: '
		[
			{
				"name": "mt*syn on youtube :3",
				"icon": "../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Higurashi",
				"icon": "../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Katawa Shoujo",
				"icon": "../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Clannad",
				"icon": "../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "Little Busters",
				"icon": "../assets/icons/dolphin.svg",
				"path": ""
			},
			{
				"name": "ddlc",
				"icon": "../assets/icons/dolphin.svg",
				"path": ""
			}
		]'
		// ddlc: 

		property var currentSystemVolume: "50"

		function fetchPinnedJSON() {
			return pinnedModel
		}

		function fetchAllAppsJSON() {
			return allAppsModel
		}

		function fetchRecentsJSON() {
			return recentsModel
		}

		function fetchPinnedDock() {
			return pinnedDockModel
		}

		function writePinnedModel(json) {
			console.log("[ Dummy Backend ] Updated pinned list")
		}

		function launchEntry(path, json) {
			console.log("[ Dummy Backend ] Received launch signal: " + path)
		}

		function launchEntryNoRecents(path) {
			console.log("[ Dummy Backend ] Received launch signal with no recent pinning: " + path)
		}

		function refreshVolume() {
			return 0
		}
}