import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

ShellRoot {
  PanelWindow {
    id: bar
    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 32
    color: "#171a20cc"
    WlrLayershell.namespace: "qs-bar"

    property bool menuOpen: false

    FileView {
      id: batteryFile
      path: "/sys/class/power_supply/BAT1/capacity"
    }

    Timer {
      id: clockTimer
      interval: 1000
      running: true
      repeat: true
      onTriggered: {
        timeText.text = Qt.formatDateTime(new Date(), "dd.MM HH:mm")
      }
    }

    Timer {
      interval: 30000
      running: true
      repeat: true
      onTriggered: batteryFile.reload()
    }

    RowLayout {
      anchors.fill: parent
      anchors.margins: 8
      spacing: 12

      RowLayout {
        spacing: 10

        Text {
          text: "framenix"
          color: "#d8dee9"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 12
        }

        Repeater {
          model: ["1", "2", "3", "4", "5"]
          delegate: Rectangle {
            width: 18
            height: 18
            radius: 0
            color: "#2a3039"

            Text {
              anchors.centerIn: parent
              text: modelData
              color: "#d8dee9"
              font.family: "JetBrainsMono Nerd Font"
              font.pixelSize: 10
            }
          }
        }
      }

      Item { Layout.fillWidth: true }

      RowLayout {
        spacing: 10

        Text {
          text: "WiFi"
          color: "#a0a6b4"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 12
        }

        Text {
          text: "VOL 50%"
          color: "#a0a6b4"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 12
        }

        Text {
          text: "BAT " + ((batteryFile.text() || "").trim().length ? (batteryFile.text() || "").trim() + "%" : "--")
          color: "#a0a6b4"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 12
        }

        Text {
          id: timeText
          text: Qt.formatDateTime(new Date(), "dd.MM HH:mm")
          color: "#d8dee9"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 12
        }
      }
    }

    MouseArea {
      anchors.fill: parent
      onClicked: bar.menuOpen = !bar.menuOpen
    }

    Rectangle {
      id: menu
      anchors.left: parent.left
      anchors.top: parent.bottom
      anchors.margins: 12
      width: 220
      height: 180
      radius: 0
      color: "#1b1f27e6"
      border.color: "#2d3340"
      border.width: 1
      visible: bar.menuOpen

      Column {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        Repeater {
          model: ["Terminal", "Browser", "Files", "Settings"]
          delegate: Rectangle {
            width: parent.width
            height: 28
            radius: 0
            color: "#262b35"

            Text {
              anchors.centerIn: parent
              text: modelData
              color: "#d8dee9"
              font.family: "JetBrainsMono Nerd Font"
              font.pixelSize: 12
            }
          }
        }
      }
    }
  }

  PanelWindow {
    id: desktopWidget
    anchors.right: true
    anchors.bottom: true
    margins.right: 24
    margins.bottom: 24
    implicitWidth: 260
    implicitHeight: 140
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "qs-widget"

    Rectangle {
      anchors.fill: parent
      radius: 0
      color: "#1f232bcc"
      border.color: "#3b4048"
      border.width: 1

      Column {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 8

        Text {
          text: "System"
          color: "#d8dee9"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 14
        }

        Rectangle {
          width: parent.width
          height: 6
          radius: 0
          color: "#2a3039"

          Rectangle {
            width: parent.width * 0.42
            height: parent.height
            radius: 0
            color: "#88c0d0"
          }
        }

        Rectangle {
          width: parent.width
          height: 6
          radius: 0
          color: "#2a3039"

          Rectangle {
            width: parent.width * 0.65
            height: parent.height
            radius: 0
            color: "#a3be8c"
          }
        }

        Text {
          text: "CPU 42%  •  RAM 65%"
          color: "#a0a6b4"
          font.family: "JetBrainsMono Nerd Font"
          font.pixelSize: 11
        }
      }
    }
  }
}
