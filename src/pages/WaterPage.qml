import QtQuick
import QtQuick.Controls
import "../components"

Item {
    id: waterPage
    property real waterTemperature: 50
    property bool waterMeterAvailable: true

    Row {
        anchors.centerIn: parent
        spacing: 16

        VoltageGauge {
            width: 360
            height: 360
            gaugeSource: "../../assets/cadran_water.png"
            gaugeSource1: "../../assets/cadran_water1.png"
            value: waterPage.waterTemperature
            minimum: 50
            maximum: 140
            linearNeedleScale: true
            needleAngleAtMinimum: -58.33
            needleAngleAtMaximum: -123.07
            failureMode: !waterPage.waterMeterAvailable
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                color: "#ffffff"
                text: Number(waterPage.waterTemperature).toFixed(0) + " °C"
            }

            Slider {
                id: waterTemperatureSlider
                anchors.horizontalCenter: parent.horizontalCenter
                orientation: Qt.Vertical
                height: 300
                from: 50
                to: 140
                stepSize: 1
                value: waterPage.waterTemperature
                onMoved: waterPage.waterTemperature = value
            }
        }
    }
}
