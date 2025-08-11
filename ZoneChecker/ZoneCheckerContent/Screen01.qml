import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15
import Analyzer   // <-- C++ class exposed from main.cpp

Item {
    id: screen
    width: 480
    height: 800
    property real safeX: interactionZone.width / 2
    property real safeY: 40

    // C++ logic object
    ThreatAnalyzer {
        id: analyzer
    }

    Rectangle {
        id: interactionZone
        width: parent.width
        height: parent.height
        anchors.centerIn: parent
        color: "#101010"
        border.color: "#00ff00"
        border.width: 2
        radius: 10

        Shape {
            anchors.fill: parent
            ShapePath {
                strokeWidth: 0
                fillColor: Qt.rgba(0, 1, 0, 0.1)
                PathAngleArc {
                    centerX: width / 2
                    centerY: height / 2
                    radiusX: 300
                    radiusY: 300
                    startAngle: 0
                    sweepAngle: 60
                }
            }
            SequentialAnimation on rotation {
                loops: Animation.Infinite
                NumberAnimation { from: 0; to: 360; duration: 3000 }
            }
        }

        ListModel {
            id: threatModel
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                const hostileProbability = 0.7;
                const isSafe = Math.random() > hostileProbability;
                const direction = analyzer.getSafeDirection(); // <- from C++
                threatModel.append({
                    x: mouse.x,
                    y: mouse.y,
                    color: isSafe ? "#00ff00" : "#ff0000",
                    dir: direction
                });
            }
        }

        // Safe zone marker
        Rectangle {
            width: 60
            height: 60
            radius: 20
            x: safeX - width / 2
            y: safeY - height / 2
            color: "lime"
            border.color: "white"
            border.width: 2
            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { to: 0.2; duration: 500 }
                NumberAnimation { to: 1.0; duration: 500 }
            }
        }

        // Threat visual markers
        Repeater {
            model: threatModel
            Rectangle {
                width: 60
                height: 60
                radius: 30
                color: model.color
                opacity: 0.9
                border.color: "white"
                border.width: 1

                x: model.x - width / 2
                y: model.y - height / 2

                // Direction label for hostile
                Text {
                    anchors.centerIn: parent
                    text: model.color === "#ff0000" ? model.dir : ""
                    color: "white"
                    font.pixelSize: 10
                }

                // Line to safe zone
                Canvas {
                    anchors.fill: parent
                    onPaint: {
                        if (model.color === "#ff0000") {
                            var ctx = getContext("2d");
                            ctx.strokeStyle = "yellow";
                            ctx.lineWidth = 2;
                            ctx.beginPath();
                            ctx.moveTo(width / 2, height / 2);

                            var dx = screen.safeX - (parent.x + width / 2);
                            var dy = screen.safeY - (parent.y + height / 2);

                            ctx.lineTo(width / 2 + dx, height / 2 + dy);
                            ctx.stroke();
                        }
                    }
                }
            }
        }
    }

    // Reset button
    Button {
        id: resetButton
        text: "Reset"
        anchors.top: interactionZone.bottom
        anchors.topMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter
        width: 120
        height: 40

        background: Rectangle {
            color: "yellow"
            radius: 8
        }

        contentItem: Text {
            text: qsTr("Reset")
            color: "black"
            font.pixelSize: 18
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            anchors.fill: parent
        }

        onClicked: {
            threatModel.clear()
        }
    }
}
