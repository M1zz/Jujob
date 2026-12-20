//
//  MorningCheer.swift
//  Jujob
//
//  아침마다 주접 한마디를 알림으로. 고른 시각에 앞으로 두 주 치를 미리 걸어 두고, 앱을 열 때마다 새로 채운다.
//  월요일에는 월요일 주접, 다른 날은 아침 주접. 이름도 앱 화면처럼 넣는다. 기기 안에서만 돈다. 무료.
//

import SwiftUI
import UserNotifications

enum MorningCheer {
    static let onKey = "morningCheer.on"
    static let minuteKey = "morningCheer.minute"
    static let defaultMinute = 8 * 60
    static let days = 14
    private static func id(_ index: Int) -> String { "morningCheer.\(index)" }

    /// 지금 뒤로 오는 아침들.
    static func mornings(after now: Date, minute: Int, calendar: Calendar = .current) -> [Date] {
        (0...days).compactMap { offset in
            calendar.date(byAdding: .day, value: offset, to: calendar.startOfDay(for: now))
                .flatMap { calendar.date(bySettingHour: minute / 60, minute: minute % 60, second: 0, of: $0) }
        }
        .filter { $0 > now }
        .prefix(days)
        .map { $0 }
    }

    /// 켜져 있으면 앞으로 두 주를 새로 채우고, 꺼져 있으면 모두 거둔다.
    static func refresh(now: Date = .now) {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: (0..<days).map(id))
        let defaults = UserDefaults.standard
        guard defaults.bool(forKey: onKey) else { return }
        let minute = defaults.object(forKey: minuteKey) as? Int ?? defaultMinute
        for (index, date) in mornings(after: now, minute: minute).enumerated() {
            let content = UNMutableNotificationContent()
            content.title = String(localized: "주접 한마디")
            let monday = Calendar.current.component(.weekday, from: date) == 2
            content.body = DailyCheerIntent.line(in: monday ? .monday : .morning).replacingOccurrences(of: "\n", with: " ")
            content.sound = .default
            let when = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: date)
            center.add(UNNotificationRequest(identifier: id(index), content: content,
                                             trigger: UNCalendarNotificationTrigger(dateMatching: when, repeats: false)))
        }
    }
}

/// 설정 ▸ 아침 주접 알림: 켜고 끄기와 시각.
struct MorningCheerRow: View {
    @AppStorage(MorningCheer.onKey) private var isOn = false
    @AppStorage(MorningCheer.minuteKey) private var minute = MorningCheer.defaultMinute
    @State private var isDenied = false
    @Environment(\.openURL) private var openURL

    private var time: Binding<Date> {
        Binding {
            Calendar.current.date(bySettingHour: minute / 60, minute: minute % 60, second: 0, of: .now) ?? .now
        } set: {
            let parts = Calendar.current.dateComponents([.hour, .minute], from: $0)
            minute = (parts.hour ?? 0) * 60 + (parts.minute ?? 0)
            MorningCheer.refresh()
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            Toggle(isOn: $isOn) {
                HStack {
                    Image(systemName: "sun.max").font(.system(size: 18)).frame(width: 28).accessibilityHidden(true)
                    Text("아침마다 주접 한마디").multilineTextAlignment(.leading)
                }
            }
            if isOn {
                DatePicker("알림 시각", selection: time, displayedComponents: .hourAndMinute)
            }
            if isDenied {
                Button("설정 앱에서 알림을 허용해 주세요") {
                    if let url = URL(string: UIApplication.openNotificationSettingsURLString) { openURL(url) }
                }
                .font(.subheadline)
                .underline()
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .foregroundStyle(JujobTheme.ink)
        .onChange(of: isOn) { on in
            Task { @MainActor in
                if on, (try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])) != true {
                    isDenied = true
                    isOn = false
                    return
                }
                if on { isDenied = false }
                MorningCheer.refresh()
            }
        }
    }
}
