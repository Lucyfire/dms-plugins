import QtQuick
import QtMultimedia
import qs.Common
import qs.Widgets
import qs.Modules.Plugins
import qs.DCommon.Widgets

PluginSettings {
    id: root
    pluginId: "alarmClock"

    StringSetting {
        id: audioLocation
        settingKey: "soundFileLocation"
        label: "Path to alarm audio file"
        description: "The audiofile must be in wav format"
        defaultValue: Paths.shortenHome(Paths.strip(Qt.resolvedUrl("./alarm.wav")))
    }

    DButton {
        iconName: testSound.playing ? "pause" : "play_arrow"
        text: testSound.playing ? "Stop" : "Test Sound"
        backgroundColor: testSound.playing ? Theme.error : Theme.primary
        onClicked: {
            if (testSound.playing) {
                testSound.stop();
            } else {
                testSound.play();
            }
        }
    }

    ToggleSetting {
        id: notificationsToggle
        settingKey: "notifications"
        label: "Send notifications"
        defaultValue: true
    }

    SelectionSetting {
        visible: notificationsToggle.value
        settingKey: "notificationUrgency"
        label: "Urgency of notifications"
        options: [
            {
                label: "Low",
                value: "low"
            },
            {
                label: "Normal",
                value: "normal"
            },
            {
                label: "Critical",
                value: "critical"
            }
        ]
        defaultValue: "normal"
    }

    StringSetting {
        visible: notificationsToggle.value
        settingKey: "snoozeMinutes"
        label: "Snooze duration"
        description: "Number in minutes"
        defaultValue: "5"
    }

    SoundEffect {
        id: testSound
        source: Paths.toFileUrl(Paths.expandTilde(audioLocation.value))
        loops: 0
    }
}
