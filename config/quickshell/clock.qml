import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

ShellRoot {
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData

      color: "transparent"
      exclusionMode: ExclusionMode.Ignore

      WlrLayershell.layer: WlrLayer.Background
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

      anchors { right: true; bottom: true }
      margins { right: 32; bottom: 32 }

      FileView {
        id: batCap
        path: "/sys/class/power_supply/BAT1/capacity"
      }

      Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: batCap.reload()
      }

      Column {
        spacing: 6

        Text {
          id: clock
          font.pixelSize: 64
          font.weight: Font.Light
          color: "#88ffffff"
          text: Qt.formatTime(new Date(), "HH:mm:ss")
        }

        Text {
          font.pixelSize: 22
          font.weight: Font.Medium
          color: "#88ffffff"
          text: (batCap.text() || "").trim() + "%"
        }
      }

      Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: clock.text = Qt.formatTime(new Date(), "HH:mm:ss")
      }

      implicitWidth: Math.max(clock.implicitWidth, 120)
      implicitHeight: clock.implicitHeight + 28
    }
  }
}


