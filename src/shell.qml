import QtQuick
import QtQuick.Effects
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

ShellRoot {
    readonly property string wpDir: "@WPDIR@"
    readonly property string launcher: "@HOME@/.config/hypr/scripts/wp-launch.sh"
    readonly property string thumbs: "@HOME@/.cache/wp-thumbs/"

    Process {
        id: proc
        onExited: Qt.quit()
    }

    PanelWindow {
        anchors { top: true; bottom: true; left: true; right: true }
        color: "#d9000000"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

        MouseArea { anchors.fill: parent; onClicked: Qt.quit() }

        Text {
            anchors { top: parent.top; topMargin: 48; horizontalCenter: parent.horizontalCenter }
            text: "Wallpapers"
            color: "white"
            font.pixelSize: 28
        }

        FileView {
            id: cur
            path: "@HOME@/.cache/wp-current"
            blockLoading: true
        }

        FolderListModel {
            id: fm
            folder: "file://" + wpDir
            nameFilters: ["*.jpg", "*.jpeg", "*.png", "*.webp", "*.mp4", "*.webm", "*.mkv", "*.mov"]
            showDirs: false
            onStatusChanged: {
                if (status !== FolderListModel.Ready) return
                try {
                    const c = cur.text().trim()
                    for (let i = 0; i < count; i++) {
                        if (get(i, "filePath") === c) {
                            view.currentIndex = i
                            break
                        }
                    }
                } catch (e) {}
            }
        }

        PathView {
            id: view
            anchors.fill: parent
            model: fm
            focus: true
            pathItemCount: 7
            preferredHighlightBegin: 0.5
            preferredHighlightEnd: 0.5
            highlightRangeMode: PathView.StrictlyEnforceRange
            snapMode: PathView.SnapToItem

            path: Path {
                startX: -150; startY: view.height / 2
                PathAttribute { name: "sc"; value: 0.55 }
                PathLine { x: view.width / 2; y: view.height / 2 }
                PathAttribute { name: "sc"; value: 1.0 }
                PathLine { x: view.width + 150; y: view.height / 2 }
                PathAttribute { name: "sc"; value: 0.55 }
            }

            function apply() {
                proc.command = ["bash", launcher, fm.get(currentIndex, "filePath")]
                proc.running = true
            }

            Keys.onLeftPressed: decrementCurrentIndex()
            Keys.onRightPressed: incrementCurrentIndex()
            Keys.onReturnPressed: apply()
            Keys.onEscapePressed: Qt.quit()

            delegate: Item {
                id: card
                required property url fileUrl
                required property string fileName
                required property int index
                width: 760; height: 428
                scale: PathView.sc
                opacity: 0.35 + 0.65 * PathView.sc
                z: PathView.sc * 10

                Image {
                    id: img
                    anchors.fill: parent
                    source: /[.](mp4|webm|mkv|mov)$/i.test(card.fileName)
                        ? "file://" + thumbs + card.fileName + ".jpg"
                        : card.fileUrl
                    sourceSize.width: 1000
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                    layer.enabled: true
                    visible: false
                }
                Rectangle {
                    id: mask
                    anchors.fill: parent
                    radius: 28
                    layer.enabled: true
                    visible: false
                }
                MultiEffect {
                    anchors.fill: parent
                    source: img
                    maskEnabled: true
                    maskSource: mask
                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: card.index === view.currentIndex
                        ? view.apply()
                        : view.currentIndex = card.index
                }
            }
        }
    }
}
