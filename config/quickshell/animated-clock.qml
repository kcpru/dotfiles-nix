import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland

ShellRoot {
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData

      color: "transparent"
      exclusionMode: ExclusionMode.Ignore

      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

      anchors { right: true; bottom: true }
      margins { right: 32; bottom: 32 }

      FileView { id: batCap; path: "/sys/class/power_supply/BAT1/capacity" }
      Timer { interval: 5000; running: true; repeat: true; onTriggered: batCap.reload() }

      Timer { id: hyprDebounce; interval: 80; repeat: false; onTriggered: Hyprland.refreshWorkspaces() }

      Connections {
        target: Hyprland
        function onRawEvent(e) {
          const n = e.name
          if (n === "openwindow" || n === "closewindow" || n === "workspace" || n === "movewindow" || n === "activewindow")
            hyprDebounce.restart()
        }
      }

      readonly property int winCount: {
        const ws = Hyprland.focusedWorkspace
        const c = ws && ws.toplevels ? ws.toplevels.count : 0
        return Number.isFinite(c) ? c : 0
      }
      readonly property bool emptyWs: winCount === 0

      Item {
        id: pod

        property real targetScale: emptyWs ? 1.0 : 0.92
        property real targetOpacity: emptyWs ? 1.0 : 0.78

        scale: targetScale
        opacity: targetOpacity

        Behavior on scale { NumberAnimation { duration: 220; easing.type: Easing.InOutCubic } }
        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.InOutCubic } }

        Rectangle {
          anchors.fill: col
          anchors.margins: -14
          radius: 18
          color: "#ffffff"
          opacity: emptyWs ? 0.10 : 0.00
          Behavior on opacity { NumberAnimation { duration: 260; easing.type: Easing.InOutCubic } }
        }

        Column {
          id: col
          spacing: 6

          Text {
            id: clock
            font.pixelSize: 64
            font.weight: emptyWs ? Font.DemiBold : Font.Light
            color: "#e6ffffff"
            text: Qt.formatTime(new Date(), "HH:mm:ss")
            Behavior on font.weight { NumberAnimation { duration: 220 } }
          }

          Text {
            font.pixelSize: 22
            font.weight: emptyWs ? Font.Bold : Font.Medium
            color: "#e6ffffff"
            text: ((batCap.text() || "").trim().length ? (batCap.text() || "").trim() + "%" : "—%")
          }
        }
      }

      Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: clock.text = Qt.formatTime(new Date(), "HH:mm:ss")
      }

      implicitWidth: col.implicitWidth
      implicitHeight: col.implicitHeight
    }
  }
}

