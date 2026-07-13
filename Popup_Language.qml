import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
	id: languageDialog
	anchors.centerIn: parent
	padding: root.width / 40
	width: root.width * 0.75
	height: root.width / 7.5 + (padding + (contentRect_languageDialog.itemHeight * 3.5) + (contentRect_languageDialog.spacing * 3) + padding)
	modal: true
	closePolicy: Popup.NoAutoClose

	property var langNames: [{"code":"cs",	"name":"Česky",			"available": true},
							 {"code":"de",	"name":"Deutsch",		"available": true},
							 {"code":"en",	"name":"English",		"available": true},
							 {"code":"fr",	"name":"Français",		"available": false},
							 {"code":"pt",	"name":"Português",		"available": false},
							 {"code":"hu",	"name":"Magyar",		"available": false},
							 {"code":"it",	"name":"Italiano",		"available": false},
							 {"code":"ja",	"name":"日本語",			"available": false},
							 {"code":"sr",	"name":"Српски",		"available": false},
							 {"code":"sk",	"name":"Slovensky",		"available": false},
							 {"code":"es",	"name":"Español",		"available": false},
							 {"code":"pl",	"name":"Polski",		"available": false}]


	// ALL Dialog
	background: Rectangle {
		id: popupBackground
		anchors.fill: parent
		color: "#EAEAEA"
		radius: root.width / 35
		border.color: "black"
		border.width: 2
	}

	// HEADER
	header: Item {
		id: headerRect_languageDialog
		anchors.top: parent.top
		anchors.left: parent.left
		anchors.right: parent.right
		height: root.width / 7.5

		Label {
			id: headline_languageDialog
			anchors.centerIn: parent
			horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
			color: "black"
			font.pixelSize: parent.height / 3
			font.bold: true
			text: root.translate(5).toUpperCase()
		}
		Item {
			anchors.top: parent.top
			anchors.right: parent.right
			anchors.bottom: parent.bottom
			width: height

			Image {
				anchors.centerIn: parent
				sourceSize.height: parent.height / 4
				fillMode: Image.PreserveAspectFit
				asynchronous: true
				source: "images/icon_cancel.svg"
			}
			MouseArea {
				anchors.fill: parent
				onClicked: root.languageScreen = false
			}
		}
		Rectangle {
			anchors.left: parent.left
			anchors.right: parent.right
			anchors.bottom: parent.bottom
			color: "black"
			height: 2
		}
	}

	// CONTENT
	contentItem: ListView {
		id: contentRect_languageDialog
		anchors.left: parent.left; anchors.leftMargin: root.width / 10
		anchors.right: parent.right; anchors.rightMargin: root.width / 10
		height: (itemHeight * 3.5) + (spacing * 3)
		spacing: root.width / 35
		clip: true

		boundsBehavior: Flickable.StopAtBounds
		flickableDirection: Flickable.VerticalFlick

		model: languageDialog.langNames
		delegate: languageDialog_content

		property real itemHeight: root.width / 12.5

		Component {
			id: languageDialog_content

			Item {
				width: contentRect_languageDialog.width
				height: contentRect_languageDialog.itemHeight
				opacity: languageDialog.langNames[index]["available"] ? 1 : 0.3

				Label {
					anchors.left: parent.left
					anchors.verticalCenter: parent.verticalCenter
					font.pixelSize: parent.height / 2
					text: languageDialog.langNames[index]["name"].toUpperCase()
				}
				Image {
					anchors.top: parent.top
					anchors.right: parent.right
					anchors.bottom: parent.bottom
					width: height / 3 * 5
					asynchronous: true
					source: "images/flag_" + languageDialog.langNames[index]["code"] + ".png"
				}
				MouseArea {
					anchors.fill: parent
					enabled: languageDialog.langNames[index]["available"]
					onClicked: { appSettings.langST = languageDialog.langNames[index]["code"]; root.languageScreen = false; }
				}
			}
		}
	}

	// FOOTER
	footer: Item{}
}
