import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import 'JavaScript_Errors.js' as ERR

ApplicationWindow {
	id: root

	visible: true
	flags: Qt.Window

	width: 480
	height: 692

	color: "white"
	title: root.translate(1)

	Settings {
		id: appSettings
		property var appServers: []
		property string langST: ["cs","en","de"].includes(Qt.locale().name.split("_")[0]) ? Qt.locale().name.split("_")[0] : "en"
	}

	property var colorScheme: [{"colorName":"blue",		"colorLow":"#C9E2F0",	"colorHigh":"#5DADE2",	"colorBorder":"#5DADE2"},
							   {"colorName":"gold",		"colorLow":"#F0D8C0",	"colorHigh":"#C68642",	"colorBorder":"#C68642"},
							   {"colorName":"green",	"colorLow":"#D8F0C0",	"colorHigh":"#7DC242",	"colorBorder":"#7DC242"},
							   {"colorName":"purple",	"colorLow":"#D8C0F0",	"colorHigh":"#8E44AD",	"colorBorder":"#8E44AD"},
							   {"colorName":"red",		"colorLow":"#F0C9D0",	"colorHigh":"#E74C3C",	"colorBorder":"#E74C3C"}]

	Component.onCompleted: {
		//appSettings.appServers = [{"description": "KLS Test", "server": "http://kls-itac-mes2-app-test", "port": 8080, "client": "01", "identifier": "curltest", color: 1},
		//						  {"description": "KLS Prod", "server": "http://kls-itac-mes2-app-test", "port": 8080, "client": "01", "identifier": "curltest", color: 2}];
		//console.log("appServers:", appSettings.appServers.length);
		//console.log(JSON.stringify(appSettings.appServers[0]))
	}

	property string user: ""
	property string password: ""
	property int serverSelected: 0
	property int serverSelectedToEdit: 0
	property var operationToChange
	property var session

	property var rawOutput_snHistory: []
	property var rawOutput_workplan: []
	property var cleanOutput: [{
			"WORKORDER_ID": 22,
			"WORKORDER_NUMBER": 10002778951,
			"PART_NUMBER": "701-50242-01",
			"WORKPLAN_ALT": 1,
			"WORKPLAN_ID": 30,
			"WORKPLAN_VERS": 6,
			"WORKSTEPS": [{
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 Lasermarking",
					"ERP_GROUP_NUMBER": "10411005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 1,
					"WORKSTEP_AVO": 10,
					"WORKSTEP_DESC": "B: DMC Laser Printing",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:09:42.138Z",
							"BOOK_REFERENCE": 12592,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1041100510",
							"STATION_DESC": "Lasermarking"
						}
					],
					"CONFIRMATION_TYPE": "L"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 Screen printing",
					"ERP_GROUP_NUMBER": "10421005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 2,
					"WORKSTEP_AVO": 20,
					"WORKSTEP_DESC": "B: Solder Paste Circuit Printing",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:10:33.030Z",
							"BOOK_REFERENCE": 12594,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1042100510",
							"STATION_DESC": "Screen printing"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 SPI",
					"ERP_GROUP_NUMBER": "10471005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 3,
					"WORKSTEP_AVO": 30,
					"WORKSTEP_DESC": "B: SPI Inspection and Verification",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:11:49.564Z",
							"BOOK_REFERENCE": 12598,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1047100510",
							"STATION_DESC": "SPI"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 placer 1",
					"ERP_GROUP_NUMBER": "10431005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 4,
					"WORKSTEP_AVO": 40,
					"WORKSTEP_DESC": "B: Pick and Place Machine 1-5",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:14:16.525Z",
							"BOOK_REFERENCE": 12602,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1043100520",
							"STATION_DESC": "TX2i machine 2 lane 1"
						}
					],
					"CONFIRMATION_TYPE": "L"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 reflow oven",
					"ERP_GROUP_NUMBER": "10451005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 5,
					"WORKSTEP_AVO": 70,
					"WORKSTEP_DESC": "B: Oven",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:14:38.323Z",
							"BOOK_REFERENCE": 12604,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1045100510",
							"STATION_DESC": "Reflow"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 AOI",
					"ERP_GROUP_NUMBER": "10473005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 6,
					"WORKSTEP_AVO": 80,
					"WORKSTEP_DESC": "B: AOI Inspection and Verification",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:15:07.373Z",
							"BOOK_REFERENCE": 12609,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1047300510",
							"STATION_DESC": "AOI"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 Screen printing",
					"ERP_GROUP_NUMBER": "10421005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 7,
					"WORKSTEP_AVO": 5010,
					"WORKSTEP_DESC": "T: Solder Paste Circuit Printing",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:11:33.064Z",
							"BOOK_REFERENCE": 12596,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1042100510",
							"STATION_DESC": "Screen printing"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 SPI",
					"ERP_GROUP_NUMBER": "10471005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 8,
					"WORKSTEP_AVO": 5020,
					"WORKSTEP_DESC": "T: SPI Inspection and Verification",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:11:54.839Z",
							"BOOK_REFERENCE": 12600,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1047100510",
							"STATION_DESC": "SPI"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 placer 1",
					"ERP_GROUP_NUMBER": "10431005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 9,
					"WORKSTEP_AVO": 5030,
					"WORKSTEP_DESC": "T: Pick and Place Machine 1-5",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:16:15.367Z",
							"BOOK_REFERENCE": 12613,
							"BOOK_STATE": "PASS",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1043100510",
							"STATION_DESC": "TX2i machine 1 lane 1"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 reflow oven",
					"ERP_GROUP_NUMBER": "10451005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 10,
					"WORKSTEP_AVO": 5060,
					"WORKSTEP_DESC": "T: Oven",
					"BOOKINGS": [{
							"BOOK_DATE": "2020-04-14T09:14:42.597Z",
							"BOOK_REFERENCE": 12606,
							"BOOK_STATE": "FAIL",
							"SEQUENCE_NUMBER": 1,
							"STATION_NUMBER": "1045100510",
							"STATION_DESC": "Reflow"
						}
					],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "Line 1 AOI",
					"ERP_GROUP_NUMBER": "10473005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 11,
					"WORKSTEP_AVO": 5070,
					"WORKSTEP_DESC": "T: AOI Inspection and Verification",
					"BOOKINGS": [],
					"CONFIRMATION_TYPE": "A"
				}, {
					"CONFIRMATION_NUMBER": 0,
					"ERP_CONFIRMATION_FLAG": true,
					"ERP_GROUP_DESC": "ICT electrical tester",
					"ERP_GROUP_NUMBER": "10480005",
					"OBLIGATORY_CONFIRM_FLAG": true,
					"PROCESS_LAYER": 2,
					"SETUP_FLAG": true,
					"WORKSTEP_NUMBER": 12,
					"WORKSTEP_AVO": 5100,
					"WORKSTEP_DESC": "T: ICT Electrical Tester",
					"BOOKINGS": [],
					"CONFIRMATION_TYPE": "L"
				}
			]
		}
	]


	StackLayout {
		id: view
		anchors.fill: parent
		currentIndex: 0

		// currentIndex: 0
		Item {
			id: view_home
			View_InitialScreen {}
		}

		// currentIndex: 1
		Item {
			id: view_overview
			View_Overview {}
		}

		// currentIndex: 2
		Item {
			id: view_settings
			View_AppSettings {}
		}
	}


	// LANGUAGE SCREEN
	property bool languageScreen: false
	onLanguageScreenChanged: languageScreen ? languageDialog.open() : languageDialog.close()
	Popup_Language { id: languageDialog }

	// LOGIN SCREEN
	property bool loginScreen: false
	onLoginScreenChanged: loginScreen ? loginDialog.open() : loginDialog.close()
	Popup_Login { id: loginDialog }

	// PROFILE SCREEN
	property bool profileScreen: false
	onProfileScreenChanged: profileScreen ? profileDialog.open() : profileDialog.close()
	Popup_Profile { id: profileDialog }

	// CHANGE STATE SCREEN
	property bool changeStateScreen: false
	onChangeStateScreenChanged: changeStateScreen ? changeStateDialog.open() : changeStateDialog.close()
	Popup_ChangeState { id: changeStateDialog }

	// ERROR POPUP
	Popup_Error { id: errorDialog }


	function formatDateTime(stamp) {
		var date = new Date(Number(stamp));
		return date;
		//return Qt.formatDateTime(date, "yyyy-dd-MM hh:mm:ss");
	}
	function getUniqueField(data, field) {
		var unique = [];
		for (var i = 0; i < data.length; i++) {
			var item = data[i][field];
			if (unique.indexOf(item) === -1) {
				unique.push(item);
			}
		}
		return unique;
	}
	function mergeWorkplanWithBookings(workplanJson, bookingsJson) {
		var bookingMap = {};
		var workorderIdMap = {};

		// Build a map of WORKSTEP_AVO to bookings and store WORKORDER_ID
		for (var i = 0; i < bookingsJson.length; i++) {
			var booking = bookingsJson[i];
			var avo = booking.WORKSTEP_AVO;

			if (!bookingMap[avo]) {
				bookingMap[avo] = [];
			}

			bookingMap[avo].push({
									 BOOK_DATE: booking.BOOK_DATE,
									 BOOK_REFERENCE: booking.BOOK_REFERENCE,
									 BOOK_STATE: booking.BOOK_STATE,
									 SEQUENCE_NUMBER: booking.SEQUENCE_NUMBER,
									 STATION_NUMBER: booking.STATION_NUMBER,
									 STATION_DESC: booking.STATION_DESC
								 });

			// Store WORKORDER_ID for each WORKORDER_NUMBER
			if (!workorderIdMap[booking.WORKORDER_NUMBER]) {
				workorderIdMap[booking.WORKORDER_NUMBER] = booking.WORKORDER_ID;
			}
		}

		// Merge bookings into workplan
		var result = [];

		for (var i = 0; i < workplanJson.length; i++) {
			var plan = workplanJson[i];
			var mergedSteps = [];

			for (var j = 0; j < plan.WORKSTEPS.length; j++) {
				var step = plan.WORKSTEPS[j];
				var avo = step.WORKSTEP_AVO;

				mergedSteps.push({
									 CONFIRMATION_NUMBER: step.CONFIRMATION_NUMBER,
									 ERP_CONFIRMATION_FLAG: step.ERP_CONFIRMATION_FLAG,
									 ERP_GROUP_DESC: step.ERP_GROUP_DESC,
									 ERP_GROUP_NUMBER: step.ERP_GROUP_NUMBER,
									 OBLIGATORY_CONFIRM_FLAG: step.OBLIGATORY_CONFIRM_FLAG,
									 PROCESS_LAYER: step.PROCESS_LAYER,
									 SETUP_FLAG: step.SETUP_FLAG,
									 WORKSTEP_NUMBER: step.WORKSTEP_NUMBER,
									 WORKSTEP_AVO: avo,
									 WORKSTEP_DESC: step.WORKSTEP_DESC,
									 BOOKINGS: bookingMap[avo] || []
								 });
			}

			var firstStep = plan.WORKSTEPS[0];
			var workorderNumber = plan.WORKORDER_NUMBER || firstStep.WORKORDER_NUMBER;

			result.push({
							WORKORDER_ID: workorderIdMap[workorderNumber] || firstStep.WORKORDER_ID,
							WORKORDER_NUMBER: workorderNumber,
							PART_NUMBER: plan.PART_NUMBER || firstStep.PART_NUMBER,
							WORKPLAN_ALT: plan.WORKPLAN_ALT || firstStep.WORKPLAN_ALT,
							WORKPLAN_ID: plan.WORKPLAN_ID || firstStep.WORKPLAN_ID,
							WORKPLAN_VERS: plan.WORKPLAN_VERS || firstStep.WORKPLAN_VERS,
							WORKSTEPS: mergedSteps
						});
		}

		// reformat fields
		for (var i=0; i<result.length; i++) {
			result[i]["WORKORDER_ID"] = Number(result[i]["WORKORDER_ID"]);
			result[i]["WORKORDER_NUMBER"] = Number(result[i]["WORKORDER_NUMBER"]);
			result[i]["WORKPLAN_ALT"] = Number(result[i]["WORKPLAN_ALT"]);
			result[i]["WORKPLAN_ID"] = Number(result[i]["WORKPLAN_ID"]);
			result[i]["WORKPLAN_VERS"] = Number(result[i]["WORKPLAN_VERS"]);

			for (var j=0; j<result[i]["WORKSTEPS"].length; j++) {
				result[i]["WORKSTEPS"][j]["CONFIRMATION_NUMBER"] = Number(result[i]["WORKSTEPS"][j]["CONFIRMATION_NUMBER"]);
				result[i]["WORKSTEPS"][j]["ERP_CONFIRMATION_FLAG"] = Boolean(Number(result[i]["WORKSTEPS"][j]["ERP_CONFIRMATION_FLAG"]));
				result[i]["WORKSTEPS"][j]["OBLIGATORY_CONFIRM_FLAG"] = Boolean(Number(result[i]["WORKSTEPS"][j]["OBLIGATORY_CONFIRM_FLAG"]));
				result[i]["WORKSTEPS"][j]["PROCESS_LAYER"] = Number(result[i]["WORKSTEPS"][j]["PROCESS_LAYER"]);
				result[i]["WORKSTEPS"][j]["SETUP_FLAG"] = Boolean(Number(result[i]["WORKSTEPS"][j]["SETUP_FLAG"]));
				result[i]["WORKSTEPS"][j]["WORKSTEP_NUMBER"] = Number(result[i]["WORKSTEPS"][j]["WORKSTEP_NUMBER"]);
				result[i]["WORKSTEPS"][j]["WORKSTEP_AVO"] = Number(result[i]["WORKSTEPS"][j]["WORKSTEP_AVO"]);

				for (var k=0; k<result[i]["WORKSTEPS"][j]["BOOKINGS"].length; k++) {
					result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_DATE"] = formatDateTime(result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_DATE"]);
					result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_REFERENCE"] = Number(result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_REFERENCE"]);
					result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["SEQUENCE_NUMBER"] = Number(result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["SEQUENCE_NUMBER"]);
					switch(result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"]) {
					case "0":	result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"] = "PASS";		break;
					case "1":	result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"] = "FAIL";		break;
					case "2":	result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"] = "SCRAP";		break;
					case "3":	result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"] = "IN_PROCESS";	break;
					case "4":	result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"] = "INVALID";		break;
					default:	result[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"] = "UNKNOWN";
					}
				}
			}
		}

		//cleanOutput
		//console.log(JSON.stringify(result));
		root.cleanOutput = result;


		// Add confirmation type
		root.login();
		for (var i=0; i<root.cleanOutput.length; i++) {
			for (var j=0; j<root.cleanOutput[i]["WORKSTEPS"].length; j++) {
				cleanOutput[i]["WORKSTEPS"][j]["CONFIRMATION_TYPE"] = root.mdataGetStationConfiguration(root.getLastOperationState(root.cleanOutput[i]["WORKORDER_NUMBER"], root.cleanOutput[i]["WORKSTEPS"][j]["WORKSTEP_NUMBER"])["station"], 8310);
			}
		}
		root.logout();
	}
	function getLastOperationState(workorder, workstep) {
		var lastKnownStateID = 0;
		var lastKnownStateValue = "";
		var lastKnownStation = "";
		var lastKnownProcessLayer = 0;
		var lastKnownWorkstepAVO = 0;
		for (var i=0; i<root.cleanOutput.length; i++) {
			if (root.cleanOutput[i]["WORKORDER_NUMBER"] === workorder) {
				for (var j=0; j<root.cleanOutput[i]["WORKSTEPS"].length; j++) {
					if (root.cleanOutput[i]["WORKSTEPS"][j]["WORKSTEP_NUMBER"] === workstep) {
						for (var k=0; k<root.cleanOutput[i]["WORKSTEPS"][j]["BOOKINGS"].length; k++) {
							if (root.cleanOutput[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_REFERENCE"] > lastKnownStateID) {
								lastKnownStateID = root.cleanOutput[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_REFERENCE"];
								lastKnownStateValue = root.cleanOutput[i]["WORKSTEPS"][j]["BOOKINGS"][k]["BOOK_STATE"];
								lastKnownStation = root.cleanOutput[i]["WORKSTEPS"][j]["BOOKINGS"][k]["STATION_NUMBER"];
								lastKnownProcessLayer = root.cleanOutput[i]["WORKSTEPS"][j]["PROCESS_LAYER"];
								lastKnownWorkstepAVO = root.cleanOutput[i]["WORKSTEPS"][j]["WORKSTEP_AVO"];
							}
						}
					}
				}
			}
		}
		return {"id":lastKnownStateID, "value":lastKnownStateValue, "station":lastKnownStation, "layer":lastKnownProcessLayer, "workstep_avo":lastKnownWorkstepAVO};
	}

	function dataCleanUp() {
		root.rawOutput_snHistory = [];
		root.rawOutput_workplan = [];
		root.cleanOutput = [];
	}
	function cleanUp() {
		Qt.inputMethod.hide();

		root.user = "";
		root.password = "";
		root.serverSelected = 0;
		root.serverSelectedToEdit = 0;
		root.session = {};

		root.dataCleanUp();
	}
	function errorhandler(errorCode) {
		errorDialog.opacity = 1;
		errorDialog.errorText = ERR.getError(errorCode);
		errorDialog.errorTimer.restart();
//console.log(errorCode, errorDialog.errorText);
	}

	function testConnection(username, password) {
		const data = {
			sessionValidationStruct: {
				stationNumber: "",
				stationPassword: "",
				user: username,
				password: password,
				client: appSettings.appServers[root.serverSelected-1]["client"],
				registrationType: "U",
				systemIdentifier: appSettings.appServers[root.serverSelected-1]["identifier"]
			}
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/regLogin", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(data));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			// errorHandler
			if (xmlhttp.responseText === "") { root.errorhandler(-9999); return; }
			if (xmlhttp.response.result.return_value !== 0) { root.errorhandler(xmlhttp.response.result.return_value); return; }

			return xmlhttp.response;
		}
	}
	function login() {
		const data = {
			sessionValidationStruct: {
				stationNumber: "",
				stationPassword: "",
				user: root.user,
				password: root.password,
				client: appSettings.appServers[root.serverSelected-1]["client"],
				registrationType: "U",
				systemIdentifier: appSettings.appServers[root.serverSelected-1]["identifier"]
			}
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/regLogin", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(data));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			// errorHandler
			if (xmlhttp.responseText === "") { root.errorhandler(-9999); return; }
			if (xmlhttp.response.result.return_value !== 0) { root.errorhandler(xmlhttp.response.result.return_value); return; }

			root.session = xmlhttp.response;
		}
	}
	function logout() {
		const data = {
			sessionContext: root.session.result.sessionContext
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/regLogout", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(data));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			root.session = undefined;
		}
	}

	function trGetSerialNumberHistoryData(serialNumber) {
		root.login();

		const inputData = {
			sessionContext: root.session.result.sessionContext,
			stationNumber: "00000001",
			serialNumber: serialNumber,
			serialNumberPos: "-1",
			processLayer: 0,
			desolvingSerialNumber: 0,
			desolvingLevel: 0,
			bookingResultKeys: ["ACTIVATE_DATE", "BOOK_DATE", "BOOK_REFERENCE", "BOOK_STATE", "BOOKING_VALID", "CYCLE_TIME", "PROCESS_LAYER", "SCT_SOURCE_MANUFACTURER_CODE", "SCT_SOURCE_MANUFACTURER_NAME", "SCT_SOURCE_SUPPLIER_CODE", "SCT_SOURCE_SUPPLIER_NAME", "SEQUENCE_NUMBER", "SERIAL_NUMBER", "SERIAL_NUMBER_ARCHIV_STAMP", "SERIAL_NUMBER_LOCK_STATE", "SERIAL_NUMBER_POS", "SERIAL_NUMBER_STATE_VALID", "SERIAL_NUMBER_TYPE", "STATION_DESC", "STATION_DIAG_DESC", "STATION_DIAG_NUMBER", "STATION_NUMBER", "WORKORDER_ID", "WORKORDER_NUMBER", "WORKSTEP_AVO", "WORKSTEP_DESC", "WORKSTEP_NUMBER", "WORKSTEP_STATE"],
			failureDataResultKeys: [],
			failureSlipDataResultKeys: [],
			measureDataResultKeys: []
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/trGetSerialNumberHistoryData", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(inputData));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			// errorHandler
			if (xmlhttp.responseText === "") { root.errorhandler(-9999); return; }
			if (xmlhttp.response.result.return_value !== 0) { root.errorhandler(xmlhttp.response.result.return_value); return; }

			var singleResult = Object();
			var j = 0;
			for (var i=0; i<xmlhttp.response.result.bookingResultValues.length; i++) {
				singleResult[inputData.bookingResultKeys[j]] = xmlhttp.response.result.bookingResultValues[i];

				if (j+1 === inputData.bookingResultKeys.length) {
					rawOutput_snHistory.push(singleResult);
					singleResult = Object();
					j = 0;
				}
				else { j++; }
			}

			//root.debugResults();
		}

		root.logout();
	}
	function mdataGetWorkplanData(workOrder) {
		root.login();

		const inputData = {
			sessionContext: root.session.result.sessionContext,
			stationNumber: "00000001",
			workplanFilter: [{"key": "WORKORDER_NUMBER", "value": workOrder}],
			workplanDataResultKeys: ["ACTIVATE_DATE", "CONFIRMATION_NUMBER", "COST_CENTER_DESC", "COST_CENTER_NUMBER", "CYCLE_TIME_MACHINE", "CYCLE_TIME_USER", "EARLIEST_START_LAY", "EARLIEST_START_PRODUCTION", "EARLIEST_START_SETUP", "EARLIEST_START_STRIPDOWN", "EARLIEST_START_TRANSPORT", "EARLIEST_START_WAIT", "EQUIPMENT_AVAILABLE", "ERP_CHANGE_NUMBER", "ERP_CONFIRMATION_FLAG", "ERP_GROUP_DESC", "ERP_GROUP_NUMBER", "LATEST_START_LAY", "LATEST_START_PRODUCTION", "LATEST_START_SETUP", "LATEST_START_STRIPDOWN", "LATEST_START_TRANSPORT", "LATEST_START_WAIT", "MAX_TEST_COUNT", "MDA_DOCUMENT_AVAILABLE", "MSL_OFFSET", "MSL_RELEVANT", "MULTIPLE_COUNT", "NUMBER_OF_WORKER_PRODUCTION", "NUMBER_OF_WORKER_SETUP", "OBLIGATORY_CONFIRM_FLAG", "PARALLEL_FLAG", "PART_NUMBER", "PROCESS_LAYER", "RESTING_TIME", "SEPARATION_FLAG", "SETUP_FLAG", "SETUP_TIME_MACHINE", "SETUP_TIME_USER", "SKILL_DESC", "SKILL_LEVEL", "STATION_DESC", "STATION_NUMBER", "TRANSPORTING_TIME", "VOUCHER_NUMBER", "WAGE_GROUP_DESC", "WAGE_GROUP_NUMBER", "WAGE_TYPE_DESC", "WAGE_TYPE_NUMBER", "WORKPLAN_ALT", "WORKPLAN_ID", "WORKPLAN_VERS", "WORKSTEP_AG", "WORKSTEP_AVO", "WORKSTEP_DESC", "WORKSTEP_INFO", "WORKSTEP_NUMBER", "WORKSTEP_NUMBER_ALT", "WORKSTEP_OVERALL_STATE", "WORKSTEP_STATE", "WORKSTEP_TEXT", "WORKSTEP_TYPE"]
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/mdataGetWorkplanData", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(inputData));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			// errorHandler
			if (xmlhttp.responseText === "") { root.errorhandler(-9999); return; }
			if (xmlhttp.response.result.return_value !== 0) { root.errorhandler(xmlhttp.response.result.return_value); return; }

			var singleResult = Object();
			var j = 0;
			for (var i=0; i<xmlhttp.response.result.workplanDataResultValues.length; i++) {
				singleResult[inputData.workplanDataResultKeys[j]] = xmlhttp.response.result.workplanDataResultValues[i];

				if (j+1 === inputData.workplanDataResultKeys.length) {
					rawOutput_workplan.push(singleResult);
					singleResult = Object();
					j = 0;
				}
				else { j++; }
			}

			var orderResult = Object();
			orderResult["WORKORDER_NUMBER"] = workOrder;
			orderResult["WORKSTEPS"] = rawOutput_workplan;

			rawOutput_workplan = [];
			rawOutput_workplan.push(orderResult);

			//console.log(JSON.stringify(rawOutput_workplan))

		}

		root.logout();
	}
	function trUploadState(state) {
		root.login();

		var inputLayer;
			 if (root.operationToChange["confirmation_type"] === "L") { inputLayer = root.operationToChange["layer"]; }				// Layer number
		else if (root.operationToChange["confirmation_type"] === "A") { inputLayer = root.operationToChange["workstep_avo"]; }		// AVO number
		else if (root.operationToChange["confirmation_type"] === "W") { inputLayer = root.operationToChange["workstep"]; }			// Workstep number
		else { console.log("inputLayer:", neco); return; }	// TODO: call errorHandler() ?

		const inputData = {
			sessionContext: root.session.result.sessionContext,
			stationNumber: root.operationToChange["station"],
			processLayer: inputLayer,
			serialNumberRef: root.operationToChange["serialNumber"],
			serialNumberRefPos: "-1",
			serialNumberState: state,
			duplicateSerialNumber: 0,
			bookDate: "-1",
			cycleTime: 0,
			serialNumberUploadKeys: [],
			serialNumberUploadValues: [],
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/trUploadState", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(inputData));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			// errorHandler
			if (xmlhttp.responseText === "") { root.errorhandler(-9999); return false; }
			if (xmlhttp.response.result.return_value !== 0) { root.errorhandler(xmlhttp.response.result.return_value); return false; }

			return true;
		}

		root.logout();
	}

	function mdataGetStationConfiguration(station, parameter) {
		const inputData = {
			sessionContext: root.session.result.sessionContext,
			stationNumber: station,
			stationConfigFilter: [{"key": "CODE_NUMBER", "value": parameter}],
			stationConfigCodeResultKeys: ["CODE_DESC", "CODE_NUMBER", "CODE_VALUE", "DATE_CHANGED", "IS_USED"],
			stationParamResultKeys: [],
			stationLicenseResultKeys: []
		};

		var xmlhttp = new XMLHttpRequest();
		xmlhttp.open("POST", appSettings.appServers[root.serverSelected-1]["server"] + ":" + appSettings.appServers[root.serverSelected-1]["port"] + "/mes/imsapi/rest/actions/mdataGetStationConfiguration", false);
		xmlhttp.setRequestHeader('Content-Type', 'application/json');
		xmlhttp.responseType = "json";
		xmlhttp.send(JSON.stringify(inputData));

		if (xmlhttp.readyState === XMLHttpRequest.DONE) {
			// errorHandler
			if (xmlhttp.responseText === "") { root.errorhandler(-9999); return; }
			if (xmlhttp.response.result.return_value !== 0) { root.errorhandler(xmlhttp.response.result.return_value); return; }

			//for (var i=0; i<xmlhttp.response.result.stationConfigCodeResultValues.length; i++) {
			//	console.log(inputData.stationConfigCodeResultKeys[i] + ":", xmlhttp.response.result.stationConfigCodeResultValues[i]);
			//}
			return xmlhttp.response.result.stationConfigCodeResultValues[2];		// CODE_VALUE

		}
	}



	function translate(id) {
		var langList = [{
							"id": 1,
							"langs": {
								"cs": "iTAC SCRAP Tool",
								"de": "iTAC SCRAP Tool",
								"en": "iTAC SCRAP Tool"
							}
						}, {
							"id": 2,
							"langs": {
								"cs": "ZMĚNA STATE",
								"de": "STAATSÄNDERUNG",
								"en": "CHANGE OF STATE"
							}
						}, {
							"id": 3,
							"langs": {
								"cs": "Změnit STATE",
								"de": "STATE ändern",
								"en": "Change STATE"
							}
						}, {
							"id": 4,
							"langs": {
								"cs": "na následující",
								"de": "zum folgenden",
								"en": "to following"
							}
						}, {
							"id": 5,
							"langs": {
								"cs": "Výběr jazyku",
								"de": "Sprachauswahl",
								"en": "Language selection"
							}
						}, {
							"id": 6,
							"langs": {
								"cs": "Uživ. jméno",
								"de": "Benutzername",
								"en": "Username"
							}
						}, {
							"id": 7,
							"langs": {
								"cs": "Heslo",
								"de": "Passwort",
								"en": "Password"
							}
						}, {
							"id": 8,
							"langs": {
								"cs": "Přihlásit",
								"de": "Einloggen",
								"en": "Login"
							}
						}, {
							"id": 9,
							"langs": {
								"cs": "Zrušit",
								"de": "Abbrechen",
								"en": "Cancel"
							}
						}, {
							"id": 10,
							"langs": {
								"cs": "Přidat",
								"de": "Hinzufügen",
								"en": "Add"
							}
						}, {
							"id": 11,
							"langs": {
								"cs": "Uložit",
								"de": "Änderung",
								"en": "Save"
							}
						}, {
							"id": 12,
							"langs": {
								"cs": "Profil",
								"de": "Profil",
								"en": "Profile"
							}
						}, {
							"id": 13,
							"langs": {
								"cs": "Popis",
								"de": "Beschreibung",
								"en": "Description"
							}
						}, {
							"id": 14,
							"langs": {
								"cs": "Server",
								"de": "Server",
								"en": "Server"
							}
						}, {
							"id": 15,
							"langs": {
								"cs": "Port",
								"de": "Port",
								"en": "Port"
							}
						}, {
							"id": 16,
							"langs": {
								"cs": "Client",
								"de": "Client",
								"en": "Client"
							}
						}, {
							"id": 17,
							"langs": {
								"cs": "Identifikátor",
								"de": "Kennung",
								"en": "Identifier"
							}
						}, {
							"id": 18,
							"langs": {
								"cs": "Barva",
								"de": "Color",
								"en": "Farbe"
							}
						}, {
							"id": 19,
							"langs": {
								"cs": "Správa profilů",
								"de": "Profilverwaltung",
								"en": "Profile management"
							}
						}, {
							"id": 20,
							"langs": {
								"cs": "Výběr iTAC serveru",
								"de": "Auswahl eines iTAC-Servers",
								"en": "Select an iTAC server"
							}
						}, {
							"id": 21,
							"langs": {
								"cs": "Zatím není žádný profil",
								"de": "Es ist noch kein Profil vorhanden",
								"en": "There is no profile yet"
							}
						}, {
							"id": 22,
							"langs": {
								"cs": "Naskenovat SN",
								"de": "Scan-SN",
								"en": "Scan SN"
							}
						}, {
							"id": 23,
							"langs": {
								"cs": "Sériové číslo",
								"de": "Seriennummer",
								"en": "Serial number"
							}
						}, {
							"id": 24,
							"langs": {
								"cs": "Materiál",
								"de": "Material",
								"en": "Material"
							}
						}, {
							"id": 25,
							"langs": {
								"cs": "Workorder",
								"de": "Arbeitsauftrag",
								"en": "Výrobní zakázka"
							}
						}, {
							"id": 26,
							"langs": {
								"cs": "ID",
								"de": "ID",
								"en": "ID"
							}
						}, {
							"id": 27,
							"langs": {
								"cs": "Pracovní krok",
								"de": "Arbeitsschritt",
								"en": "Workstep"
							}
						}, {
							"id": 28,
							"langs": {
								"cs": "State",
								"de": "State",
								"en": "State"
							}
						}, {
							"id": 29,
							"langs": {
								"cs": "Ukončit",
								"de": "Beenden",
								"en": "Exit"
							}
						}, {
							"id": 30,
							"langs": {
								"cs": "verze",
								"de": "version",
								"en": "version"
							}
						}, {
							"id": 31,
							"langs": {
								"cs": "Jazyk",
								"de": "Sprache",
								"en": "Language"
							}
						}, {
							"id": 32,
							"langs": {
								"cs": "Modrá",
								"de": "Blau",
								"en": "Blue"
							}
						}, {
							"id": 33,
							"langs": {
								"cs": "Zlatá",
								"de": "Gold",
								"en": "Gold"
							}
						}, {
							"id": 34,
							"langs": {
								"cs": "Zelená",
								"de": "Grün",
								"en": "Green"
							}
						}, {
							"id": 35,
							"langs": {
								"cs": "Fialová",
								"de": "Lila",
								"en": "Purple"
							}
						}, {
							"id": 36,
							"langs": {
								"cs": "Červená",
								"de": "Rot",
								"en": "Red"
							}
						}
					];

		for (var i=0; i<langList.length; i++) {
			if (langList[i]["id"] === id) {
				return langList[i]["langs"][appSettings.langST];
			}
		}
		return "Translation not found!";
	}

}
