// aws_file.qml
import QtQuick 2.15

Item {
    id: awsFetcher
    property string timestamp: ""
    property string latitude: "0.0"
    property string longitude: "0.0"
    property string speed: "0.0"


    property string targetTimestamp: "2025-07-30T12:00:00Z"
    property string currentURL: "https://svjausvkhj.execute-api.ap-south-1.amazonaws.com/prod/getitemfromtsecond?Dev_ID=1"

    signal dataUpdated(string timestamp, double latitude, double longitude,double speed)


    function updateURL(index){

        var Dev_ID = index;  // Since index 0 → device_id=1
         currentURL = "https://svjausvkhj.execute-api.ap-south-1.amazonaws.com/prod/getitemfromtsecond?Dev_ID=" + Dev_ID;
       // currentURL = "https://svjausvkhj.execute-api.ap-south-1.amazonaws.com/prod/getitemfromtsecond?Dev_ID=Rein_Etoll_001"
    }

    function fetchData() {
        var url = currentURL;
        var cacheBuster = "?t=" + new Date().getTime();  // avoid cache
        console.log("Fetching URL:", url);
        var xhr = new XMLHttpRequest();
        xhr.open("GET", url);
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    try {
                        console.log("entered xhr status")
                        var jsonArray = JSON.parse(xhr.responseText);
                        if (Array.isArray(jsonArray) && jsonArray.length > 0) {
                            console.log("json array")

                            var latest = jsonArray[0];

                            // Update properties
                            timestamp = latest.Tstamp_LTE || "";
                            latitude = latest.Lat || 0.0;
                            longitude = latest.Lon || 0.0;
                            speed = latest.speed || 0.0;


                            console.log("lat and lon data", latitude,longitude);
                            var lati = converttostandard(latitude);
                            var longi = converttostandard(longitude);

                            dataUpdated(timestamp, lati, longi, speed);
                        }
                    } catch (e) {
                        console.log("fetchData() function e1")
                        console.error("JSON parse error:", e);
                    }
                } else {
                    console.log("fetchData() function e2")
                    console.error("HTTP error:", xhr.status);
                }
            }
        }
        xhr.send();
    }

    function converttostandard(coord) {
        var floatCoord = parseFloat(coord);

        var degrees = Math.floor(floatCoord / 100);
        var minutes = floatCoord - (degrees * 100);

        var decimalDegrees = degrees + (minutes / 60);

        // Round to 4 decimal places
        return parseFloat(decimalDegrees.toFixed(4));
    }


}
