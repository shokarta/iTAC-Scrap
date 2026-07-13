import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
	id: mainRect
	anchors.fill: parent
	gradient: Gradient {
		GradientStop { position: 0.0; color: root.serverSelected > 0 ? root.colorScheme[appSettings.appServers[root.serverSelected-1]["color"]]["colorLow"] : "white"; }
		GradientStop { position: 1.0; color: root.serverSelected > 0 ? root.colorScheme[appSettings.appServers[root.serverSelected-1]["color"]]["colorHigh"] : "white"; }
	}

	property string serialNumberInput: snInput.text

	Flickable {
		id: main
		anchors.fill: parent
		boundsBehavior: Flickable.StopAtBounds
		flickableDirection: Flickable.VerticalFlick
		contentHeight: mainLayout.height

		ColumnLayout {
			id: mainLayout
			width: parent.width
			spacing: main.width / 17.5

			// HEADER
			ColumnLayout {
				id: mainLayoutHeader
				Layout.fillWidth: true
				spacing: 0

				Item {
					Layout.fillWidth: true
					Layout.preferredHeight: main.width / 7.5

					Image {
						anchors.verticalCenter: parent.verticalCenter
						anchors.left: parent.left
						anchors.leftMargin: main.width / 30
						height: parent.height / 1.5
						source: "images/icon_back.svg"
						fillMode: Image.PreserveAspectFit
						asynchronous: true
						MouseArea {
							anchors.fill: parent
							onClicked: { root.cleanUp(); view.currentIndex = 0; }
						}
					}
					Label {
						anchors.centerIn: parent
						font.bold: true
						font.pixelSize: parent.height * 0.4
						text: root.translate(22) + ":"
					}
				}

				// Space
				Item { Layout.fillWidth: true; Layout.preferredHeight: main.width / 100 }

				RowLayout {
					Layout.alignment: Qt.AlignHCenter
					Layout.preferredHeight: main.width / 12.5
					spacing: main.width / 100

					TextField {
						id: snInput
						Layout.fillHeight: true
						Layout.preferredWidth: main.width / 1.75
						focus: true
						horizontalAlignment: TextField.AlignHCenter
						verticalAlignment: TextField.AlignVCenter
						placeholderText: root.translate(23).toUpperCase()
						placeholderTextColor: "#D3D3D3"
						inputMethodHints: Qt.ImhNoPredictiveText
						text: "70150242-2778951-G11-01-000002"

						property bool keyboardVisible: Qt.inputMethod.visible
						onKeyboardVisibleChanged: if (keyboardVisible && snInput.activeFocus) { Qt.inputMethod.hide(); }
					}

					Button {
						id: clearButton
						Layout.fillHeight: true
						Layout.preferredWidth: height
						flat: false
						highlighted: false
						font.pixelSize: height / 2
						text: "×"
						onClicked: { snInput.clear(); root.dataCleanUp(); }
					}

					Button {
						id: refreshButton
						Layout.fillHeight: true
						Layout.preferredWidth: height
						flat: false
						highlighted: false
						font.pixelSize: height / 2
						text: "↻"
						onClicked: {
							root.dataCleanUp();
							root.trGetSerialNumberHistoryData(snInput.text);		// 70150242-2778951-G11-01-000002

							var uniqueWorkOrders = root.getUniqueField(root.rawOutput_snHistory, "WORKORDER_NUMBER");
							for (var i=0; i<uniqueWorkOrders.length; i++) {
								root.mdataGetWorkplanData(uniqueWorkOrders[i]);
							}

							root.mergeWorkplanWithBookings(rawOutput_workplan, rawOutput_snHistory);
						}
					}
				}

			}

			// RESULTS
			Repeater {
				id: repeatWorkorder
				model: root.cleanOutput

				delegate: ColumnLayout {
					id: mainLayoutContent
					Layout.fillWidth: true
					spacing: -1

					required property int index
					property int workorderIndex: mainLayoutContent.index

					// Header data
					RowLayout {
						Layout.alignment: Qt.AlignHCenter
						Layout.preferredHeight: main.width / 12.5
						spacing: -1

						Label {
							Layout.fillWidth: true
							Layout.fillHeight: true
							horizontalAlignment: Text.AlignHCenter
							verticalAlignment: Text.AlignVCenter
							font.pixelSize: height * 0.4
							textFormat: Text.RichText
							text: if (root.cleanOutput.length > 0) { return "<b>" + root.translate(24) + ":</b><br>" + root.cleanOutput[0]["PART_NUMBER"]; } else { return ""; }
						}

						Label {
							Layout.fillWidth: true
							Layout.fillHeight: true
							horizontalAlignment: Text.AlignHCenter
							verticalAlignment: Text.AlignVCenter
							font.pixelSize: height * 0.4
							textFormat: Text.RichText
							text: if (root.cleanOutput.length > 0) { return "<b>" + root.translate(25) + ":</b><br>" + root.cleanOutput[0]["WORKORDER_NUMBER"]; } else { return ""; }
						}
					}

					// Space
					Item { Layout.fillWidth: true; Layout.preferredHeight: main.width / 80 }

					// Table HEADER
					RowLayout {
						id: contentHeader
						Layout.alignment: Qt.AlignHCenter
						Layout.preferredHeight: headerHeight
						spacing: -1

						property real headerHeight: main.width / 15
						property real headerColumn1: (mainLayoutContent.width - main.width / 33.333*2) * 0.2
						property real headerColumn2: (mainLayoutContent.width - main.width / 33.333*2) * 0.6
						property real headerColumn3: (mainLayoutContent.width - main.width / 33.333*2) * 0.2

						Rectangle {
							Layout.fillHeight: true
							Layout.preferredWidth: contentHeader.headerColumn1
							gradient: Gradient {
								GradientStop { position: 0.0; color: "#E2E2E2"; }
								GradientStop { position: 1.0; color: "#CCCCCC"; }
							}
							border.width: 1
							border.color: "black"

							Label {
								anchors.centerIn: parent
								font.pixelSize: parent.height * 0.5
								font.bold: true
								text: root.translate(26).toUpperCase()
							}
						}
						Rectangle {
							Layout.fillHeight: true
							Layout.preferredWidth: contentHeader.headerColumn2
							gradient: Gradient {
								GradientStop { position: 0.0; color: "#E2E2E2"; }
								GradientStop { position: 1.0; color: "#CCCCCC"; }
							}
							border.width: 1
							border.color: "black"

							Label {
								anchors.centerIn: parent
								font.pixelSize: parent.height * 0.5
								font.bold: true
								text: root.translate(27).toUpperCase()
							}
						}
						Rectangle {
							Layout.fillHeight: true
							Layout.preferredWidth: contentHeader.headerColumn3
							gradient: Gradient {
								GradientStop { position: 0.0; color: "#E2E2E2"; }
								GradientStop { position: 1.0; color: "#CCCCCC"; }
							}
							border.width: 1
							border.color: "black"

							Label {
								anchors.centerIn: parent
								font.pixelSize: parent.height * 0.5
								font.bold: true
								text: root.translate(28).toUpperCase()
							}
						}
					}

					// Table RESULTS
					Repeater {
						id: repeatWorkstep
						model: root.cleanOutput[workorderIndex]["WORKSTEPS"]

						delegate: RowLayout {
							id: contentItem
							Layout.alignment: Qt.AlignHCenter
							Layout.preferredHeight: contentHeader.headerHeight
							spacing: -1

							required property int index
							property int workstepIndex: contentItem.index

							property var lastState: root.getLastOperationState(root.cleanOutput[workorderIndex]["WORKORDER_NUMBER"], root.cleanOutput[workorderIndex]["WORKSTEPS"][workstepIndex]["WORKSTEP_NUMBER"])

							Rectangle {
								Layout.fillHeight: true
								Layout.preferredWidth: contentHeader.headerColumn1
								color: "white"
								border.width: 1
								border.color: "black"

								Label {
									anchors.centerIn: parent
									font.pixelSize: parent.height * 0.4
									font.bold: false
									text: String(root.cleanOutput[workorderIndex]["WORKSTEPS"][workstepIndex]["WORKSTEP_AVO"]).padStart(4, '0')
								}
							}
							Rectangle {
								Layout.fillHeight: true
								Layout.preferredWidth: contentHeader.headerColumn2
								color: "white"
								border.width: 1
								border.color: "black"

								Label {
									anchors.centerIn: parent
									font.pixelSize: parent.height * 0.4
									font.bold: false
									text: root.cleanOutput[workorderIndex]["WORKSTEPS"][workstepIndex]["WORKSTEP_DESC"]
								}
							}
							Rectangle {
								id: test
								Layout.fillHeight: true
								Layout.preferredWidth: contentHeader.headerColumn3
								color:		if (contentItem.lastState["value"] === "PASS") { return "#75FA8D"; }
									   else if (contentItem.lastState["value"] === "FAIL") { return "#FFFD55"; }
									   else if (contentItem.lastState["value"] === "SCRAP") { return "#FF5858"; }
									   else { return "#D3D3D3"; }
								border.width: 1		// test.displayAnimation ? 3 : 1
								border.color: "black"

								property bool displayAnimation: {
									const worksteps =  root.cleanOutput[workorderIndex]["WORKSTEPS"];
									const index = [...worksteps].reverse().findIndex(ws => Array.isArray(ws["BOOKINGS"]) && ws["BOOKINGS"].length > 0);
									const lastWorkstep = index !== -1 ? worksteps.length - 1 - index : -1;

									if (lastWorkstep === workstepIndex) {
										if (["FAIL","IN_PROCESS"].includes(contentItem.lastState["value"])) { return true; }
										else { return false; }
									}
									else { return false; }
								}

								SequentialAnimation on opacity {
									id: clickAnimation
									loops: Animation.Infinite
									running: test.displayAnimation
									NumberAnimation { to: 0.3; duration: 800; easing.type: Easing.InOutQuad }
									NumberAnimation { to: 1.0; duration: 800; easing.type: Easing.InOutQuad }
								}

								Label {
									id: stateLabel
									anchors.centerIn: parent
									font.pixelSize: parent.height * 0.4
									font.bold: false
									text: if (contentItem.lastState["value"] === "") { return "-"; }
										  else { return lastState["value"]; }
								}

								MouseArea {
									anchors.fill: parent
									enabled: test.displayAnimation
									onClicked: {
										root.operationToChange = {"serialNumber": snInput.text,
																  "workorder": root.cleanOutput[workorderIndex]["WORKORDER_NUMBER"],
																  "workstep": root.cleanOutput[workorderIndex]["WORKSTEPS"][workstepIndex]["WORKSTEP_NUMBER"],
																  "station": contentItem.lastState["station"],
																  "lastStateReference": contentItem.lastState["id"],
																  "layer": contentItem.lastState["layer"],
																  "workstep_avo": contentItem.lastState["workstep_avo"],
																  "confirmation_type": root.cleanOutput[workorderIndex]["WORKSTEPS"][workstepIndex]["CONFIRMATION_TYPE"]};
										root.changeStateScreen = true;
									}
								}
							}
						}
					}
				}
			}

			// Extra Space
			Item { Layout.fillWidth: true; Layout.preferredHeight: main.width / 35 }
		}
	}
}
