import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Popup {
    id: dateTimePopup
    width: 500
    height: 200
    modal: true
    focus: true

    onVisibleChanged: {
        if (visible && parent) {
            x = (parent.width - width) / 2;
            y = (parent.height - height) / 2;
        }
    }

    property string mode: "start"  // "start" or "end"
    signal updatePressed(string mode, string datetimeStr)

    property string initialDateTime: ""

    function generateDays() {
        var days = [];
        for (var d = 1; d <= 31; d++) days.push(d.toString().padStart(2, '0'));
        return days;
    }

    function generateMonths() {
        var months = [];
        for (var m = 1; m <= 12; m++) months.push(m.toString().padStart(2, '0'));
        return months;
    }

    function generateYears() {
        var years = [];
        for (var y = 2023; y <= 2035; y++) years.push(y.toString());
        return years;
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 10

        // Date Selectors
        RowLayout {
            spacing: 10
            ComboBox { id: dayBox; model: generateDays() }
            ComboBox { id: monthBox; model: generateMonths() }
            ComboBox { id: yearBox; model: generateYears() }
        }

        // Time Selectors
        RowLayout {
            spacing: 10
            Label { text: "Hour:" }
            TextField {
                id: hourField
                width: 40
                placeholderText: "HH"
                inputMethodHints: Qt.ImhDigitsOnly
                validator: IntValidator { bottom: 0; top: 23 }
            }

            Label { text: "Minute:" }
            TextField {
                id: minuteField
                width: 40
                placeholderText: "MM"
                inputMethodHints: Qt.ImhDigitsOnly
                validator: IntValidator { bottom: 0; top: 59 }
            }
        }

        // ColumnLayout {
        //     anchors.centerIn: parent
        //     spacing: 10

            // Label {
            //     text: mode === "start" ? "Select Start Date & Time" : "Select End Date & Time"
            //     font.bold: true
            //     font.pointSize: 14
            // }

            // Your existing layout: date + time fields

            RowLayout {
                spacing: 10
                Button {
                    text: "Update"
                    onClicked: {
                        const selectedDate = yearBox.currentText + "-" + monthBox.currentText + "-" + dayBox.currentText;
                        const selectedTime = hourField.text.padStart(2, '0') + ":" + minuteField.text.padStart(2, '0');
                        const datetimeStr = selectedDate + " " + selectedTime;
                        updatePressed(mode, datetimeStr)
                        dateTimePopup.close()
                    }
                }

                Button {
                    text: "Cancel"
                    onClicked: dateTimePopup.close()
                }
            }
        }

        // Buttons
        // RowLayout {
        //     spacing: 20
        //     Button {
        //         text: "Update"
        //         onClicked: {
        //             var dateStr = yearBox.currentText + "-" + monthBox.currentText + "-" + dayBox.currentText;
        //             var timeStr = hourField.text.padStart(2, '0') + ":" + minuteField.text.padStart(2, '0');
        //             updatePressed(dateStr + " " + timeStr);
        //             dateTimePopup.close();
        //         }
        //     }

        //     Button {
        //         text: "Cancel"
        //         onClicked: dateTimePopup.close()
        //     }
        // }
    // }
}
