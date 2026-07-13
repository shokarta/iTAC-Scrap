import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
	id: profileDialog
	anchors.centerIn: parent
	padding: root.width / 40
	width: root.width * 0.9
	height: root.width / 7.5 + (root.width / 40 + root.width / 12.5 * 6 + contentRect_profileDialog.spacing * 5 + root.width / 40) + root.width / 7.5
	modal: true
	closePolicy: Popup.NoAutoClose

	property bool editMode: root.serverSelectedToEdit > 0 && appSettings.appServers.length > 0

	// ALL Dialog
	background: Rectangle {
		id: popupBackground
		anchors.fill: parent
		gradient: Gradient {
			GradientStop { position: 0.0; color: root.colorScheme[colorValue.currentIndex]["colorLow"]; }
			GradientStop { position: 1.0; color: root.colorScheme[colorValue.currentIndex]["colorHigh"]; }
		}
		radius: root.width / 35
		border.color: "black"
		border.width: 2
	}

	// HEADER
	header: Item {
		id: headerRect_profileDialog
		anchors.top: parent.top
		anchors.left: parent.left
		anchors.right: parent.right
		height: root.width / 7.5

		Item {
			anchors.top: parent.top
			anchors.left: parent.left
			anchors.bottom: parent.bottom
			width: height
			visible: profileDialog.editMode

			Image {
				anchors.centerIn: parent
				sourceSize.height: parent.height / 2.5
				fillMode: Image.PreserveAspectFit
				asynchronous: true
				source: "images/icon_delete.svg"
			}
			MouseArea {
				anchors.fill: parent
				onClicked: {
					var originalData = appSettings.appServers;

					originalData.splice(root.serverSelectedToEdit-1, 1);

					appSettings.appServers = originalData;

					root.cleanUp();
					root.profileScreen = false;
				}
			}
		}
		Label {
			id: headline_profileDialog
			anchors.centerIn: parent
			horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
			color: "black"
			font.pixelSize: parent.height / 3
			font.bold: true
			text: (profileDialog.editMode ? root.translate(11).toUpperCase() : root.translate(10).toUpperCase()) + " " + root.translate(12).toUpperCase()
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
				onClicked: { root.cleanUp(); root.profileScreen = false; }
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
	contentItem: ColumnLayout {
		id: contentRect_profileDialog
		anchors.left: parent.left; anchors.leftMargin: root.width / 40
		anchors.right: parent.right; anchors.rightMargin: root.width / 40
		spacing: root.width / 100

		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				id: descriptionLabel
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(13) + ":"

				SequentialAnimation {
					id: descriptionAnimation
					loops: 3
					ColorAnimation { target: descriptionLabel;	property: "color";	to: "red";		duration: 300 }
					ColorAnimation { target: descriptionLabel;	property: "color";	to: "black";	duration: 300 }
				}
			}
			TextField {
				id: descriptionValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.4
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				inputMethodHints: Qt.ImhNoPredictiveText
				text: profileDialog.editMode ? appSettings.appServers[root.serverSelectedToEdit-1]["description"] : ""
			}
		}
		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				id: serverLabel
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(14) + ":"

				SequentialAnimation {
					id: serverAnimation
					loops: 3
					ColorAnimation { target: serverLabel;	property: "color";	to: "red";		duration: 300 }
					ColorAnimation { target: serverLabel;	property: "color";	to: "black";	duration: 300 }
				}
			}
			TextField {
				id: serverValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.7
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				inputMethodHints: Qt.ImhNoPredictiveText
				text: profileDialog.editMode ? appSettings.appServers[root.serverSelectedToEdit-1]["server"] : ""
			}
		}
		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				id: portLabel
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(15) + ":"

				SequentialAnimation {
					id: portAnimation
					loops: 3
					ColorAnimation { target: portLabel;	property: "color";	to: "red";		duration: 300 }
					ColorAnimation { target: portLabel;	property: "color";	to: "black";	duration: 300 }
				}
			}
			TextField {
				id: portValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.2
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				inputMethodHints: Qt.ImhNoPredictiveText
				text: profileDialog.editMode ? appSettings.appServers[root.serverSelectedToEdit-1]["port"] : ""
			}
		}
		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				id: clientLabel
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(16) + ":"

				SequentialAnimation {
					id: clientAnimation
					loops: 3
					ColorAnimation { target: clientLabel;	property: "color";	to: "red";		duration: 300 }
					ColorAnimation { target: clientLabel;	property: "color";	to: "black";	duration: 300 }
				}
			}
			TextField {
				id: clientValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.1
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				inputMethodHints: Qt.ImhNoPredictiveText
				text: profileDialog.editMode ? appSettings.appServers[root.serverSelectedToEdit-1]["client"] : ""
			}
		}
		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				id: identifierLabel
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(17) + ":"

				SequentialAnimation {
					id: identifierAnimation
					loops: 3
					ColorAnimation { target: identifierLabel;	property: "color";	to: "red";		duration: 300 }
					ColorAnimation { target: identifierLabel;	property: "color";	to: "black";	duration: 300 }
				}
			}
			TextField {
				id: identifierValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.4
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				inputMethodHints: Qt.ImhNoPredictiveText
				text: profileDialog.editMode ? appSettings.appServers[root.serverSelectedToEdit-1]["identifier"] : ""
			}
		}
		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				id: colorLabel
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(18) + ":"
			}
			ComboBox {
				id: colorValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_profileDialog.width * 0.3
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				model: [root.translate(32), root.translate(33), root.translate(34), root.translate(35), root.translate(36)]
				currentIndex: if (profileDialog.editMode) { return appSettings.appServers[root.serverSelectedToEdit-1]["color"]; }
							  else { return 0; }
			}
		}
	}

	// FOOTER
	footer: RowLayout {
		id: footerRect_profileDialog
		anchors.left: parent.left
		anchors.right: parent.right
		anchors.bottom: parent.bottom
		height: root.width / 7.5
		spacing: root.width / 40

		// CANCEL Button
		Rectangle {
			id: buttonCancel_profileDialog
			Layout.alignment: Qt.AlignBottom
			Layout.bottomMargin: root.width / 40
			Layout.fillWidth: true
			Layout.leftMargin: root.width / 40
			Layout.preferredHeight: root.width / 10
			radius: root.width / 50
			gradient: Gradient {
				GradientStop { position: 0.0; color: "#E82A18" }
				GradientStop { position: 1.0; color: "#AC1B11" }
			}
			border.color: "#9C150F"
			border.width: 2

			Label {
				anchors.centerIn: parent
				color: "white"
				font.pixelSize: parent.height / 2.5
				text: root.translate(9)
			}
			MouseArea {
				anchors.fill: parent
				onClicked: { root.cleanUp(); root.profileScreen = false; }
			}
		}

		// CONFIRM Button
		Rectangle {
			id: buttonConfirm_profileDialog
			Layout.alignment: Qt.AlignBottom
			Layout.bottomMargin: root.width / 40
			Layout.fillWidth: true
			Layout.rightMargin: root.width / 40
			Layout.preferredHeight: root.width / 10
			radius: root.width / 50
			gradient: Gradient {
				GradientStop { position: 0.0; color: "#73C872"; }
				GradientStop { position: 1.0; color: "#28962A"; }
			}
			border.color: "#0F9B0F"
			border.width: 2

			Label {
				anchors.centerIn: parent
				color: "black"
				font.pixelSize: parent.height / 2.5
				text: profileDialog.editMode ? root.translate(11) : root.translate(10)
			}
			MouseArea {
				anchors.fill: parent
				onClicked: {
					var errorFound = false;
					if (descriptionValue.text === "" || identifierValue.length < 3) { descriptionAnimation.start(); errorFound = true; }
					if (!(() => { try { new URL(serverValue.text); return true; } catch(e) { return false; } })()) { serverAnimation.restart(); errorFound = true; }
					if (portValue.text.trim() === "" || isNaN(portValue.text.trim()) || Number(portValue.text) < 1 || Number(portValue.text) > 65535) { portAnimation.restart(); errorFound = true; }
					if (clientValue.text.trim() === "" || isNaN(clientValue.text.trim()) || Number(clientValue.text) < 1 || Number(clientValue.text) > 99) { clientAnimation.restart(); errorFound = true; }
					if (identifierValue.text === "" || identifierValue.length < 3) { identifierAnimation.restart(); errorFound = true; }
					if (errorFound === true) { return; }

					var originalData = appSettings.appServers;

					if (profileDialog.editMode) {
						originalData[root.serverSelectedToEdit-1]["description"] = descriptionValue.text;
						originalData[root.serverSelectedToEdit-1]["server"] = serverValue.text.replace(/\/$/, "");
						originalData[root.serverSelectedToEdit-1]["port"] = Number(portValue.text);
						originalData[root.serverSelectedToEdit-1]["client"] = clientValue.text;
						originalData[root.serverSelectedToEdit-1]["identifier"] = identifierValue.text;
						originalData[root.serverSelectedToEdit-1]["color"] = colorValue.currentIndex;
					}
					else {
						var newProfile = Object();
							newProfile.description = descriptionValue.text;
							newProfile.server = serverValue.text.replace(/\/$/, "");
							newProfile.port = Number(portValue.text);
							newProfile.client = clientValue.text;
							newProfile.identifier = identifierValue.text;
							newProfile.color = colorValue.currentIndex;

						//originalData.push(newProfile);				// not working
						originalData = [...originalData, newProfile];
					}


					appSettings.appServers = [];
					appSettings.appServers = originalData;

					root.cleanUp();
					root.profileScreen = false;
				}
			}
		}
	}
}
