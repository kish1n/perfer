import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 900
    height: 700
    visible: true
    color: "#f0f0f0"
    title: qsTr("Cache & Memory Benchmark")

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        // Header
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 40
            color: "#0078d4"
            radius: 4

            Text {
                anchors.centerIn: parent
                text: "Cache & Memory Benchmark"
                font.pixelSize: 18
                font.bold: true
                color: "white"
            }
        }

        // Main content area
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10

            // Left panel - System Info
            Rectangle {
                Layout.preferredWidth: 280
                Layout.fillHeight: true
                color: "white"
                border.color: "#d0d0d0"
                border.width: 1
                radius: 4

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 10

                    // CPU Info Section
                    GroupBox {
                        Layout.fillWidth: true
                        title: "CPU Information"
                        font.bold: true

                        ColumnLayout {
                            anchors.fill: parent
                            spacing: 5

                            InfoRow { label: "Processor:"; value: "AMD Ryzen 9 7950X" }
                            InfoRow { label: "Cores:"; value: "16" }
                            InfoRow { label: "Threads:"; value: "32" }
                            InfoRow { label: "Base Clock:"; value: "4.5 GHz" }
                            InfoRow { label: "Boost Clock:"; value: "5.7 GHz" }
                        }
                    }

                    // Cache Info Section
                    GroupBox {
                        Layout.fillWidth: true
                        title: "Cache Information"
                        font.bold: true

                        ColumnLayout {
                            anchors.fill: parent
                            spacing: 5

                            InfoRow { label: "L1 Data:"; value: "512 KB" }
                            InfoRow { label: "L1 Inst:"; value: "512 KB" }
                            InfoRow { label: "L2 Cache:"; value: "16 MB" }
                            InfoRow { label: "L3 Cache:"; value: "64 MB" }
                        }
                    }

                    // Memory Info Section
                    GroupBox {
                        Layout.fillWidth: true
                        title: "Memory Information"
                        font.bold: true

                        ColumnLayout {
                            anchors.fill: parent
                            spacing: 5

                            InfoRow { label: "Type:"; value: "DDR5" }
                            InfoRow { label: "Size:"; value: "32 GB" }
                            InfoRow { label: "Speed:"; value: "6000 MHz" }
                            InfoRow { label: "Channels:"; value: "Dual" }
                        }
                    }

                    Item { Layout.fillHeight: true }
                }
            }

            // Right panel - Benchmark Results
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "white"
                border.color: "#d0d0d0"
                border.width: 1
                radius: 4

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 10

                    // Latency Results
                    GroupBox {
                        Layout.fillWidth: true
                        title: "Latency Test Results"
                        font.bold: true

                        GridLayout {
                            anchors.fill: parent
                            columns: 3
                            rowSpacing: 8
                            columnSpacing: 10

                            // Headers
                            Text { text: "Level"; font.bold: true; font.pixelSize: 12 }
                            Text { text: "Size"; font.bold: true; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
                            Text { text: "Latency"; font.bold: true; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }

                            Rectangle { Layout.columnSpan: 3; Layout.fillWidth: true; height: 1; color: "#d0d0d0" }

                            // L1 Cache
                            Text { text: "L1 Cache"; font.pixelSize: 11 }
                            Text { text: "32 KB"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "1.2 ns"; font.pixelSize: 11; color: "#00aa00"; horizontalAlignment: Text.AlignRight }

                            // L2 Cache
                            Text { text: "L2 Cache"; font.pixelSize: 11 }
                            Text { text: "1 MB"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "3.8 ns"; font.pixelSize: 11; color: "#00aa00"; horizontalAlignment: Text.AlignRight }

                            // L3 Cache
                            Text { text: "L3 Cache"; font.pixelSize: 11 }
                            Text { text: "64 MB"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "12.5 ns"; font.pixelSize: 11; color: "#88aa00"; horizontalAlignment: Text.AlignRight }

                            // Memory
                            Text { text: "Memory"; font.pixelSize: 11 }
                            Text { text: "32 GB"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "78.3 ns"; font.pixelSize: 11; color: "#dd7700"; horizontalAlignment: Text.AlignRight }
                        }
                    }

                    // Bandwidth Results
                    GroupBox {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        title: "Bandwidth Test Results (MB/s)"
                        font.bold: true

                        GridLayout {
                            anchors.fill: parent
                            columns: 4
                            rowSpacing: 8
                            columnSpacing: 10

                            // Headers
                            Text { text: "Level"; font.bold: true; font.pixelSize: 12 }
                            Text { text: "Read"; font.bold: true; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
                            Text { text: "Write"; font.bold: true; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
                            Text { text: "Copy"; font.bold: true; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }

                            Rectangle { Layout.columnSpan: 4; Layout.fillWidth: true; height: 1; color: "#d0d0d0" }

                            // L1 Cache
                            Text { text: "L1 Cache"; font.pixelSize: 11 }
                            Text { text: "1,024,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "1,024,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "1,024,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }

                            // L2 Cache
                            Text { text: "L2 Cache"; font.pixelSize: 11 }
                            Text { text: "512,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "512,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "512,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }

                            // L3 Cache
                            Text { text: "L3 Cache"; font.pixelSize: 11 }
                            Text { text: "256,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "256,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "256,000"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }

                            // Memory
                            Text { text: "Memory"; font.pixelSize: 11 }
                            Text { text: "48,320"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "46,890"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                            Text { text: "45,120"; font.pixelSize: 11; horizontalAlignment: Text.AlignRight }
                        }
                    }

                    // Control buttons
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        Button {
                            text: "Start Benchmark"
                            Layout.fillWidth: true
                            font.pixelSize: 12

                            background: Rectangle {
                                color: parent.pressed ? "#005a9e" : (parent.hovered ? "#0086d4" : "#0078d4")
                                radius: 4
                            }

                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font: parent.font
                            }
                        }

                        Button {
                            text: "Export Results"
                            Layout.fillWidth: true
                            font.pixelSize: 12

                            background: Rectangle {
                                color: parent.pressed ? "#606060" : (parent.hovered ? "#808080" : "#707070")
                                radius: 4
                            }

                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font: parent.font
                            }
                        }
                    }
                }
            }
        }

        // Status bar
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 25
            color: "#e0e0e0"
            border.color: "#d0d0d0"
            border.width: 1
            radius: 4

            Text {
                anchors.left: parent.left
                anchors.leftMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                text: "Ready"
                font.pixelSize: 11
                color: "#333"
            }
        }
    }

    // Custom component for info rows
    component InfoRow: RowLayout {
        property string label: ""
        property string value: ""
        
        Layout.fillWidth: true
        spacing: 5

        Text {
            text: parent.label
            font.pixelSize: 11
            color: "#666"
            Layout.preferredWidth: 90
        }

        Text {
            text: parent.value
            font.pixelSize: 11
            font.bold: true
            color: "#000"
            Layout.fillWidth: true
        }
    }
}