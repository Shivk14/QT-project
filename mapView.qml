// MapView.qml
import QtQuick 2.15
import QtQuick.Window
import QtQuick.Layouts
import QtLocation
import QtPositioning
import QtQuick.Controls

Item {

    id: mapRoot

    anchors.fill: parent
    property var coordinateList: []

    property var carCoord: QtPositioning.coordinate(0, 0)
    property var routePoints: []
    property real speed: 0.0
    property real bearingAngle: 0.0





    Plugin {
        id: mapviewPlugin
        name: "osm"  // OpenStreetMap

        PluginParameter {
            name: "osm.mapping.host"
            value: "https://b.tile.openstreetmap.fr/osmfr/"
        }

        PluginParameter
        {
            name: "osm.mapping.custom.host"
            value: "https://b.tile.openstreetmap.fr/osmfr/"
        }

        PluginParameter {
            name: "osm.mapping.providers"
            value: "custom"
        }
    }

    Map {
        id: map
        anchors.fill: parent
      /*  plugin: Plugin {
            name: "osm"
            PluginParameter {
                name: "osm.mapping.providers"
                value: "custom"
            }
            PluginParameter {
                name: "osm.mapping.custom.url"
                value: "https://tile.openstreetmap.org/{z}/{x}/{y}.png"
            }
        }*/
        plugin: Plugin {
            name: "osm"
            PluginParameter {
                name: "osm.mapping.providers"
                value: "custom"
            }
            PluginParameter {
                name: "osm.mapping.custom.url"
                value: "https://b.tile.openstreetmap.fr/osmfr/{z}/{x}/{y}.png"
            }
        }

        center: QtPositioning.coordinate(0, 0)
        zoomLevel: 14

        Label {
            text: "© OpenStreetMap contributors, Tiles: OSM France"
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            padding: 6
            background: Rectangle {
                color: "black"
                opacity: 0.6
                radius: 4
            }
            color: "white"
            font.pixelSize: 10
            z: 1001
        }


        // Enable smoother mouse wheel zoom manually
        WheelHandler {
            id: wheelHandler
            target: map
            onWheel: (event) => {
                if (event.angleDelta.y > 0)
                    map.zoomLevel += 1
                else if (event.angleDelta.y < 0)
                    map.zoomLevel -= 1
            }
        }

        // Point a location on the map with car image
        MapQuickItem {
            id: carMarker
            coordinate: mapRoot.carCoord //w.coordinates.lat, w.coordinates.lng

            anchorPoint.x: carImage.width / 2
            anchorPoint.y: carImage.height / 2

            // Center the icon horizontally and vertically


            sourceItem: Image {
                id: carImage
                source: "car_icon.png"
                smooth: true
                transformOrigin: Item.Center

                // Dynamically resize based on zoom level
                width: map.zoomLevel * 5
                height: map.zoomLevel * 5

                visible: True
                onStatusChanged: {
                    if (status === Image.Error) {
                        console.error("Failed to load car image!");
                    }
                }

                // rotation: carHeading
            }
        }

        MapPolyline {
            id: routeLine
            line.width: 5
            line.color: "blue"
            path: routePoints
        }

        property real lastX: 0
        property real lastY: 0

        DragHandler {
            id: dragHandler
            target: null

            onActiveChanged: {
                if (active) {
                    // Start of drag: reset previous offset
                    map.lastX = translation.x
                    map.lastY = translation.y
                }
            }

            onTranslationChanged: {
                const dx = translation.x - map.lastX
                const dy = translation.y - map.lastY

                const scale = 1;  // Adjust for pan speed
                map.pan(-dx * scale, -dy * scale)

                map.lastX = translation.x
                map.lastY = translation.y

            }
        }
        /*function updateCoordinatesInternal(lat, lon ,speed) {
            if (lat === undefined || lon === undefined || speed === undefined) {
                console.warn("Invalid coordinates:", lat, lon,speed)
                return;
            }
            mapRoot.speed=parseFloat(speed);
            var coordinates = QtPositioning.coordinate(parseFloat(lat), parseFloat(lon));
            mapRoot.carCoord = coordinates;
            map.center = coordinates;
            routePoints.push(coordinates);
            routeLine.path = routePoints;

        }*/
        function calculateBearing(lat1, lon1, lat2, lon2) {
            const toRadians = Math.PI / 180;
            const toDegrees = 180 / Math.PI;

            const φ1 = lat1 * toRadians;
            const φ2 = lat2 * toRadians;
            const Δλ = (lon2 - lon1) * toRadians;

            const y = Math.sin(Δλ) * Math.cos(φ2);
            const x = Math.cos(φ1) * Math.sin(φ2) -
                      Math.sin(φ1) * Math.cos(φ2) * Math.cos(Δλ);
            let θ = Math.atan2(y, x);
            θ = θ * toDegrees;
            return (θ + 360) % 360; // Normalize to 0-360
        }

        function updateCoordinatesInternal(lat, lon, speed) {
            if (lat === undefined || lon === undefined || speed === undefined) {
                console.warn("Invalid coordinates:", lat, lon, speed)
                return;
            }

            console.log("updates lat lon", lat, lon)

           // mapRoot.speed = parseFloat(speed);
            var newCoord = QtPositioning.coordinate(parseFloat(lat), parseFloat(lon));
            console.log("coordinates", newCoord.latitude)

            // If there is a previous coordinate, calculate bearing
            if (routePoints.length > 0) {
                var lastCoord = routePoints[routePoints.length - 1];
                /*var bearing = calculateBearing(lastCoord.latitude, lastCoord.longitude,
                                               newCoord.latitude, newCoord.longitude);*/
                console.log("Bearing:", bearing);
                // if (bearing!="")
                // if (mapRoot.bearingAngle !== bearing) {
                //        mapRoot.bearingAngle = bearing;
                //    }


            }

            mapRoot.carCoord = newCoord;
            map.center = newCoord;
            routePoints.push(newCoord);
            routeLine.path = routePoints;
        }




    }

    Rectangle {
        id: infoOverlay
        width: 220
        height: 80
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 16
        color: Qt.rgba(0, 0, 0, 0.5)   // Semi-transparent black
        radius: 10
        z: 1000              // Important when inside Loader
        visible: true

        Column {
            anchors.centerIn: parent
            spacing: 6

            Text {
                text: "Speed: " + mapRoot.speed.toFixed(1)+ " km/h"
                color: "white"
                font.pixelSize: 16
            }

            Text {
                // text: "Bearing Angle: " + mapRoot.bearingAngle.toFixed(1) + "°"
                text: "Bearing Angle: " + 0 + "°"
                color: "white"
                font.pixelSize: 16
            }
        }
    }

    function resetPlot() {
        console.log("reset plot")
        coordinateList = []  // Clear previous polyline
        routeLine.path = coordinateList
    }

    function updateCoordinates(lat, lon,speed) {
        lat = parseFloat(lat);
        lon = parseFloat(lon);
        speed =parseFloat(speed);
        console.log("Parsed speed:", speed);
        map.updateCoordinatesInternal(lat, lon ,speed);

    }

}
