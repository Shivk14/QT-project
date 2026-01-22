// Home.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    anchors.fill: parent

    property alias timestampReceived: awsData.timestamp
    property alias latitudeReceived: awsData.latitude
    property alias longitudeReceived: awsData.longitude
    property alias speedReceived: awsData.speed
    property bool locateFlag: false
    property date startDateTime: new Date()
    property date endDateTime: new Date()

    property string userid: ""


    AWSData{
        id: awsData
        onDataUpdated: {
            console.log("signal data Updated:", timestamp, latitude, longitude,speed)
            timestampReceived = timestamp
            latitudeReceived = latitude
            longitudeReceived = longitude
            speedReceived=speed



        }
    }

    MapView{
        id: mapView
    }

    DateAndTimePage{
        id: updateDateAndTime
        onUpdatePressed: (mode, datetimeStr) => {
            if (mode === "start") {
                console.log("start time value")
                startTimeText.text = datetimeStr
            } else if (mode === "end") {
                console.log("end time value")
                endTimeText.text = datetimeStr
            }
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 10

        // 70% of the space for the map
        Rectangle {
            Layout.preferredWidth: parent.width * 0.7
            Layout.fillHeight: true
            color: "#e0e0e0" // optional background color

            Loader {
                id: mapLoader
                anchors.fill: parent
                source: "MapView.qml"
            }
        }

        // Remaining 30% - you can add other widgets here
        Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "#ffffff"
                anchors.margins: 7
                anchors.leftMargin: 50

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 7

                    Button{
                        id: locateButton
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.topMargin: 10
                        anchors.leftMargin: 10
                        text: "Locate"
                        onClicked: {
                            locateFlag = true
                        }
                    }

                    Button{
                        id: startTimeFilter
                        anchors.left: locateButton.right
                        anchors.top: parent.top
                        // anchors.right: endTimeFilter.left
                        anchors.leftMargin: 15
                        anchors.topMargin: 10
                        // anchors.rightMargin: 1
                        text: "Start Time"
                        onClicked: {
                            console.log("Start time clicked")
                            updateDateAndTime.mode = "start"
                            updateDateAndTime.open()
                        }
                    }

                    Button{
                        id: endTimeFilter
                        anchors.left: startTimeFilter.right
                        anchors.top: parent.top
                        // anchors.right: deviceSelectButton.left
                        anchors.leftMargin: 15
                        // anchors.rightMargin: 15
                        anchors.topMargin: 10
                        text: "End Time"
                        onClicked: {
                            console.log("Filter clicked")
                            updateDateAndTime.mode = "end"
                            updateDateAndTime.open()
                        }
                    }

                    ComboBox {
                        id: deviceSelectButton
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.topMargin: 10
                        anchors.rightMargin: 10
                        width: 200

                        model: [
                            // { name: "Select Device", id: "" },
                            { name: "My Device", id: userid },
                          //  { name: "Device B", id: "deviceB_id" },
                           // { name: "Device C", id: "deviceC_id" }
                        ]

                        textRole: "name"  // Display the name in the dropdown

                        onCurrentIndexChanged: {
                            if (currentIndex === 0) {
                                const selectedId = model[currentIndex].id;
                                awsData.updateURL(selectedId);  // Use device id instead of index
                                locateFlag = false;
                                mapLoader.item.resetPlot();
                                console.log("Selected Device ID:", selectedId);
                            }
                        }
                    }

                    Label {
                        text: "GPS Data"
                        font.pixelSize: 25
                        Layout.alignment: Qt.AlignHCenter
                    }

                    // Table header
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 7
                        Layout.alignment: Qt.AlignHCenter

                        Label { text: "Timestamp"; font.bold: true; Layout.preferredWidth: 100 }
                        Label { text: "Latitude"; font.bold: true; Layout.preferredWidth: 90 }
                        Label { text: "Longitude"; font.bold: true; Layout.preferredWidth: 90 }
                    }

                    // ListView for data rows
                    ListView {
                        id: gpsListView
                        Layout.alignment: Qt.AlignHCenter
                        Layout.fillHeight: true
                        Layout.preferredWidth: 350
                        model: gpsModel
                        clip: true

                        delegate: Item {
                            width: gpsListView.width
                            height: 30

                            RowLayout {
                                anchors.horizontalCenter: parent.horizontalCenter
                                spacing: 7

                                Label { text: model.timestamp; Layout.preferredWidth: 130 }
                                Label { text: model.lat; Layout.preferredWidth: 90 }
                                Label { text: model.lon; Layout.preferredWidth: 100 }
                            }
                        }
                    }
                }
            }
        }

        // Sample ListModel with dummy GPS data
        ListModel {
            id: gpsModel
            Layout.alignment: Qt.AlignHCenter
        }

        function addData(ts, lat, lon) {
            gpsModel.append({
            timestamp: ts,
            lat: lat,
            lon: lon
            });

            gpsListView.positionViewAtEnd()

            console.log("GPS Model")
        }

        Timer {
            id: fetchTimer
            interval: 1000  // 1 second
            running: true
            repeat: true
            triggeredOnStart: true

            property int count: 0

            onTriggered: {
                var result = awsData.fetchData();  // calling function from data.qml
                addData(timestampReceived.toString(), latitudeReceived.toString(), longitudeReceived.toString());
                console.log("Fetched before maploader:", timestampReceived, latitudeReceived, longitudeReceived);
                if (locateFlag){
                    if (mapLoader.item) {
                        var lat = 37.7749
                        var lon = -122.4194
                        var speed=0
                        // mapLoader.item.updateCoordinates(result.latitude, result.longitude);
                        console.log("latitude received", latitudeReceived.toString())
                        mapLoader.item.updateCoordinates(latitudeReceived.toString(), longitudeReceived.toString(),speedReceived.toString());
                    } else {
                        console.log("MapView not yet loaded")
                    }
                }

                // addData(result.timestamp, result.latitude, result.longitude);
                // addData(timestampReceived.toString(), latitudeReceived.toString(), longitudeReceived.toString());
                // console.log("Fetched before maploader:", timestampReceived, latitudeReceived, longitudeReceived);
                // if (locateFlag){
                //     if (mapLoader.item) {
                //         var lat = 37.7749
                //         var lon = -122.4194
                //         // mapLoader.item.updateCoordinates(result.latitude, result.longitude);
                //         console.log("latitude received", latitudeReceived.toString())
                //         mapLoader.item.updateCoordinates(latitudeReceived.toString(), longitudeReceived.toString());
                //     } else {
                //         console.log("MapView not yet loaded")
                //     }
                // }

            }
        }

}
