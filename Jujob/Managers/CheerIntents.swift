//
//  CheerIntents.swift
//  Jujob
//
//  "오늘의 주접 하나" — Siri 가 주접 한마디를 읽어 준다. 낮 2시 전에는 아침용(월요일 아침에는 월요일용), 그 뒤로는 저녁용에서 고른다.
//  "오늘의 주접 면접전 응원해 줘" — 앱의 기분 · 상황 갈래(QuoteCategory)에서 고른다.
//  둘 다 앱처럼 '당신'을 내 이름으로 바꾸고(이름 넣기), 그 글을 돌려줘 단축어에서 메시지 · 메모로 이어 쓸 수 있다.
//  Spotlight: 즐겨찾기한 주접을 싣는다(iOS 18+). 누르면 즐겨찾기 화면이 열린다.
//

import AppIntents
import CoreSpotlight
import CoreTransferable
import Foundation

struct DailyCheerIntent: AppIntent {
    static let title = LocalizedStringResource("주접 한마디", comment: "Siri: read one cheerful compliment")
    static let description = IntentDescription(
        LocalizedStringResource("지금 시간에 맞는 주접 한마디를 읽어 줍니다.", comment: "Siri: daily cheer description")
    )

    func perform() async throws -> some IntentResult & ReturnsValue<String> & ProvidesDialog {
        let text = Self.line(in: Self.mood(at: .now))
        return .result(value: text, dialog: IntentDialog(stringLiteral: text.replacingOccurrences(of: "\n", with: " ")))
    }

    /// 그 갈래에서 주접 하나를 골라 이름을 넣는다. 갈래가 비어 있으면 전체에서.
    static func line(in category: QuoteCategory) -> String {
        let pool = QuotesManager.quotes(in: category)
        let quote = (pool.isEmpty ? QuotesManager.quotes : pool).randomElement()
        return UserPreferencesManager.shared.customizeQuote(quote?.text ?? "")
    }

    /// 지금 시간에 맞는 갈래. 월요일 아침에는 월요일 주접, 그 밖에는 낮 2시를 기준으로 아침 · 저녁.
    /// 야근 · 생일처럼 때를 알 수 없는 갈래는 사람이 고를 때만 나온다.
    static func mood(at date: Date, calendar: Calendar = .current) -> QuoteCategory {
        let parts = calendar.dateComponents([.hour, .weekday], from: date)
        guard (parts.hour ?? 0) < 14 else { return .evening }
        return parts.weekday == 2 ? .monday : .morning
    }
}

// MARK: - 상황별 주접

/// 앱의 기분 · 상황 고르기와 같은 갈래. 이름은 앱 화면과 같은 문구를 쓴다.
extension QuoteCategory: AppEnum {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(
        name: LocalizedStringResource("상황", comment: "Siri: the mood or situation to pick a compliment for")
    )
    static let caseDisplayRepresentations: [QuoteCategory: DisplayRepresentation] = [
        .morning: "아침", .evening: "저녁", .feelingDown: "기분다운", .tough: "힘들때",
        .beforeWork: "일시작전", .beforeExercise: "운동전", .commute: "출근길", .afterWork: "퇴근길",
        .beforeExam: "시험전", .beforeInterview: "면접전", .beforeDate: "데이트전", .motivation: "동기부여",
        .confidence: "자신감", .healing: "힐링", .monday: "월요일", .overtime: "야근",
        .birthday: "생일", .fandom: "덕질", .random: "아무거나",
    ]
}

/// "면접 전 응원해 줘" — 고른 상황의 주접 한마디를 읽어 주고 글로 돌려준다.
struct SituationCheerIntent: AppIntent {
    static let title = LocalizedStringResource("상황별 주접", comment: "Siri: a compliment for a chosen situation")
    static let description = IntentDescription(
        LocalizedStringResource("고른 상황에 맞는 주접 한마디를 읽어 주고 글로 돌려줍니다.", comment: "Siri: situation cheer description")
    )

    @Parameter(title: LocalizedStringResource("상황", comment: "Siri: the mood or situation to pick a compliment for"),
               requestValueDialog: IntentDialog(LocalizedStringResource("어떤 상황이에요?", comment: "Siri: asks which situation")))
    var situation: QuoteCategory

    static var parameterSummary: some ParameterSummary {
        Summary("\(\.$situation) 주접 한마디")
    }

    func perform() async throws -> some IntentResult & ReturnsValue<String> & ProvidesDialog {
        let text = DailyCheerIntent.line(in: situation)
        return .result(value: text, dialog: IntentDialog(stringLiteral: text.replacingOccurrences(of: "\n", with: " ")))
    }
}

// MARK: - 즐겨찾는 주접

/// 앱 화면으로 넘기는 요청. MainContentView 가 즐겨찾기 시트를 열고 내린다.
final class JujobRouter: ObservableObject {
    static let shared = JujobRouter()
    @Published var showFavorites = false
}

struct FavoriteCheerEntity: AppEntity, Transferable {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(
        name: LocalizedStringResource("즐겨찾는 주접", comment: "Siri/Spotlight: a compliment the user saved to favorites")
    )
    static let defaultQuery = FavoriteCheerQuery()

    /// 주접 글 그대로 (즐겨찾기는 글로 저장된다).
    let id: String

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(id.replacingOccurrences(of: "\n", with: " "))")
    }

    /// 단축어 · 다른 앱으로는 주접 글 그대로 넘긴다.
    static var transferRepresentation: some TransferRepresentation {
        ProxyRepresentation(exporting: \.id)
    }

    static var all: [FavoriteCheerEntity] {
        UserPreferencesManager.shared.favoriteQuotes.sorted().map(FavoriteCheerEntity.init)
    }

    /// Spotlight 에 싣는 주접을 이 즐겨찾기에 맞춘다. 앱을 열 때와 즐겨찾기를 바꿀 때 부른다.
    static func reindex(_ favorites: Set<String>) {
        guard #available(iOS 18.0, *) else { return }
        let entities = favorites.sorted().map(FavoriteCheerEntity.init)
        Task {
            let index = CSSearchableIndex.default()
            try? await index.deleteAppEntities(ofType: FavoriteCheerEntity.self)
            try? await index.indexAppEntities(entities)
        }
    }
}

@available(iOS 18.0, *)
extension FavoriteCheerEntity: IndexedEntity {}

struct FavoriteCheerQuery: EntityStringQuery {
    func entities(for identifiers: [String]) async throws -> [FavoriteCheerEntity] {
        let wanted = Set(identifiers)
        return FavoriteCheerEntity.all.filter { wanted.contains($0.id) }
    }

    func entities(matching string: String) async throws -> [FavoriteCheerEntity] {
        FavoriteCheerEntity.all.filter { $0.id.localizedCaseInsensitiveContains(string) }
    }

    func suggestedEntities() async throws -> [FavoriteCheerEntity] {
        FavoriteCheerEntity.all
    }
}

/// 즐겨찾기 화면을 연다. Spotlight · Siri 결과를 누르면 여기로 온다.
struct OpenFavoriteCheerIntent: OpenIntent {
    static let title = LocalizedStringResource("즐겨찾는 주접 열기", comment: "Siri/Spotlight: open a saved compliment")
    static let description = IntentDescription(
        LocalizedStringResource("즐겨찾기한 주접을 앱에서 엽니다.", comment: "Siri: open saved compliment description")
    )

    @Parameter(title: LocalizedStringResource("즐겨찾는 주접", comment: "Siri/Spotlight: a compliment the user saved to favorites"),
               description: LocalizedStringResource("열어 볼 즐겨찾는 주접", comment: "Siri: saved compliment parameter description"))
    var target: FavoriteCheerEntity

    init() {}

    @MainActor
    func perform() async throws -> some IntentResult {
        JujobRouter.shared.showFavorites = true
        return .result()
    }
}

// MARK: - Siri 문구

struct JujobShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: DailyCheerIntent(),
            phrases: ["Hype me up with \(.applicationName)", "Cheer me up with \(.applicationName)", "\(.applicationName) one line"],
            shortTitle: "A Little Cheer",
            systemImageName: "heart"
        )
        AppShortcut(
            intent: SituationCheerIntent(),
            phrases: [
                "I need some \(\.$situation) hype from \(.applicationName)",
                "Cheer me on for \(\.$situation) with \(.applicationName)",
                "\(.applicationName) \(\.$situation) cheer"
            ],
            shortTitle: LocalizedStringResource("상황별 주접", comment: "Siri: a compliment for a chosen situation"),
            systemImageName: "sparkles"
        )
    }
}
