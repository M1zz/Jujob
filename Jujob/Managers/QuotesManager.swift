//
//  QuotesManager.swift
//  Jujob
//
//  Created by hyunho lee on 2023/07/04.
//

import Foundation

/// This is the quote model
struct Quote {
    var text: String
    var category: QuoteCategory
    var author: String = String(localized: "anonymous")
}

/// This is the list of categories for quotes
enum QuoteCategory: String, CaseIterable, Identifiable {
    case morning = "아침"
    case evening = "저녁"
    case feelingDown = "기분다운"
    case tough = "힘들때"
    case beforeWork = "일시작전"
    case beforeExercise = "운동전"
    case commute = "출근길"
    case afterWork = "퇴근길"
    case beforeExam = "시험전"
    case beforeInterview = "면접전"
    case beforeDate = "데이트전"
    case motivation = "동기부여"
    case confidence = "자신감"
    case healing = "힐링"
    case monday = "월요일"
    case overtime = "야근"
    case birthday = "생일"
    case fandom = "덕질"
    case random = "랜덤"

    var id: Int { hashValue }

    /// rawValue 는 저장 키(위젯 설정)라 바꾸지 않는다. 화면에는 이 번역된 이름을 쓴다.
    var displayName: String {
        switch self {
        case .morning: return String(localized: "아침")
        case .evening: return String(localized: "저녁")
        case .feelingDown: return String(localized: "기분다운")
        case .tough: return String(localized: "힘들때")
        case .beforeWork: return String(localized: "일시작전")
        case .beforeExercise: return String(localized: "운동전")
        case .commute: return String(localized: "출근길")
        case .afterWork: return String(localized: "퇴근길")
        case .beforeExam: return String(localized: "시험전")
        case .beforeInterview: return String(localized: "면접전")
        case .beforeDate: return String(localized: "데이트전")
        case .motivation: return String(localized: "동기부여")
        case .confidence: return String(localized: "자신감")
        case .healing: return String(localized: "힐링")
        case .monday: return String(localized: "월요일")
        case .overtime: return String(localized: "야근")
        case .birthday: return String(localized: "생일")
        case .fandom: return String(localized: "덕질")
        case .random: return String(localized: "아무거나")
        }
    }

    var emoji: String {
        switch self {
        case .morning: return "🌅"
        case .evening: return "🌙"
        case .feelingDown: return "😔"
        case .tough: return "💪"
        case .beforeWork: return "💼"
        case .beforeExercise: return "🏃"
        case .commute: return "🚶"
        case .afterWork: return "🏠"
        case .beforeExam: return "📝"
        case .beforeInterview: return "👔"
        case .beforeDate: return "💕"
        case .motivation: return "🔥"
        case .confidence: return "✨"
        case .healing: return "🌿"
        case .monday: return "🗓️"
        case .overtime: return "🌃"
        case .birthday: return "🎂"
        case .fandom: return "🎤"
        case .random: return "🎲"
        }
    }
}

/// This is the main quotes manager where you will write your own quotes
/// 문구는 Quotes.xcstrings(키 quote.NNN)에서 번역된다. defaultValue 가 한국어 원문.
/// 키 번호는 순서대로 붙였으니 새 문구는 끝 번호 다음으로 추가하고 기존 번호는 바꾸지 않는다.
class QuotesManager {

    /// 그 갈래의 주접. "아무거나"는 전부.
    static func quotes(in category: QuoteCategory) -> [Quote] {
        category == .random ? quotes : quotes.filter { $0.category == category }
    }

    static let quotes: [Quote] = [
        // 아침용
        Quote(text: String(localized: "quote.001", defaultValue: "오늘도 빛나는 하루의 시작!\n당신은 이미 충분히 멋져요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.002", defaultValue: "아침 해처럼 빛나는 당신,\n오늘도 최고의 하루 될 거예요!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.003", defaultValue: "일어난 것만으로도 대단해요!\n오늘 하루도 화이팅!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.004", defaultValue: "당신의 아침은 세상에서\n가장 아름다운 시작이에요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.005", defaultValue: "오늘 하루도 당신이\n주인공이에요!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.006", defaultValue: "눈을 뜬 순간부터\n당신은 이미 승리자!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.007", defaultValue: "커피보다 달콤한 당신의\n아침 미소!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.008", defaultValue: "오늘도 당신답게,\n그게 최고예요!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.009", defaultValue: "아침부터 그렇게 예뻐도 돼요?\n범죄예요, 얼굴 범죄.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.010", defaultValue: "굿모닝? 노노!\n당신이 있어서 베스트모닝!", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.011", defaultValue: "일어나자마자 보는 당신,\n눈호강 제대로 하네요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.012", defaultValue: "오늘 아침에도 세상에서\n제일 빛나는 사람 발견!", table: "Quotes"), category: .morning),

        // 저녁용
        Quote(text: String(localized: "quote.013", defaultValue: "오늘 하루도 고생했어요!\n당신은 정말 대단해요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.014", defaultValue: "하루를 마무리하는 당신의 모습,\n정말 멋져요!", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.015", defaultValue: "오늘도 최선을 다한 당신,\n자랑스러워요!", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.016", defaultValue: "피곤하지만 그래도\n오늘 하루 잘 버텼어요!", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.017", defaultValue: "당신의 하루는 언제나\n가치 있어요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.018", defaultValue: "오늘도 무사히 마쳤다는 것,\n그것만으로 충분해요!", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.019", defaultValue: "밤하늘의 별처럼\n당신도 빛나요!", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.020", defaultValue: "저녁인데도 여전히 빛나네요.\n어떻게 하루종일 예뻐요?", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.021", defaultValue: "하루 종일 수고했어요.\n당신이라서 다행이에요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.022", defaultValue: "오늘도 당신 덕분에\n세상이 아름다웠어요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.023", defaultValue: "밤에 봐도 레전드,\n낮에 봐도 레전드.", table: "Quotes"), category: .evening),

        // 기분 다운됐을 때
        Quote(text: String(localized: "quote.024", defaultValue: "괜찮아요, 힘든 날도 있는 거예요.\n당신은 충분히 잘하고 있어요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.025", defaultValue: "지금은 힘들어도\n당신은 이겨낼 수 있어요!", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.026", defaultValue: "완벽하지 않아도 돼요.\n있는 그대로의 당신이 최고예요!", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.027", defaultValue: "힘들 때는 쉬어가도 돼요.\n당신의 속도로 가면 돼요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.028", defaultValue: "당신은 생각보다\n훨씬 강한 사람이에요!", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.029", defaultValue: "이 또한 지나갈 거예요.\n당신은 할 수 있어요!", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.030", defaultValue: "기분이 다운되어도\n당신의 가치는 변하지 않아요!", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.031", defaultValue: "슬픔도 당신의 일부예요.\n모든 감정을 느껴도 괜찮아요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.032", defaultValue: "힘들 때 더 빛나는 거 알아요?\n다이아몬드도 압력을 받아야 생기잖아요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.033", defaultValue: "우울하면 저 보세요.\n당신한테 미쳐서 저도 우울해요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.034", defaultValue: "기분 다운? 그럴 때일수록\n당신은 세상에서 제일 소중해요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.035", defaultValue: "슬퍼도 예쁘고,\n울어도 예뻐요. 어쩔 거예요?", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.036", defaultValue: "지금 힘들어도\n당신이라는 존재 자체가 기적이에요.", table: "Quotes"), category: .feelingDown),

        // 힘들 때
        Quote(text: String(localized: "quote.037", defaultValue: "지금은 힘들지만,\n당신은 반드시 해낼 거예요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.038", defaultValue: "어려운 순간일수록\n당신의 진가가 드러나요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.039", defaultValue: "포기하지 마세요.\n당신은 충분히 강해요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.040", defaultValue: "힘든 시기를 견디는 당신,\n정말 대단해요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.041", defaultValue: "오늘의 고난은 내일의\n성장 밑거름이에요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.042", defaultValue: "당신은 생각보다\n훨씬 더 많이 견딜 수 있어요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.043", defaultValue: "이 힘든 순간도\n곧 추억이 될 거예요!", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.044", defaultValue: "힘들어도 당신은 빛나요.\n다이아도 깎여야 빛나잖아요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.045", defaultValue: "지금 힘들다고요?\n그래도 당신은 세상에서 제일 예뻐요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.046", defaultValue: "당신이 버티는 게\n누군가에겐 희망이에요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.047", defaultValue: "힘들어 죽겠어도\n예쁜 건 어쩔 수 없네요.", table: "Quotes"), category: .tough),

        // 일 시작 전
        Quote(text: String(localized: "quote.048", defaultValue: "오늘도 당신은 할 수 있어요!\n자신감 있게 시작해봐요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.049", defaultValue: "당신의 능력을 믿어요!\n오늘도 멋진 하루 될 거예요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.050", defaultValue: "준비된 당신,\n이미 성공의 반이에요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.051", defaultValue: "오늘 할 일도\n당신이라면 문제없어요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.052", defaultValue: "당신의 열정이\n오늘을 빛낼 거예요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.053", defaultValue: "파이팅! 오늘도\n당신답게 해내봐요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.054", defaultValue: "일 시작 전 당신의 모습,\n이미 프로페셔널이에요!", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.055", defaultValue: "일하기 싫다고요?\n그래도 당신 얼굴은 열일 중이에요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.056", defaultValue: "오늘도 출근길 비주얼 미쳤어요.\n회사가 당신 덕분에 빛나네요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.057", defaultValue: "당신이 일하는 모습,\n그게 바로 아트예요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.058", defaultValue: "일 시작도 전에\n벌써 완벽한 당신.", table: "Quotes"), category: .beforeWork),

        // 운동 전
        Quote(text: String(localized: "quote.059", defaultValue: "운동하는 당신,\n이미 멋진 사람이에요!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.060", defaultValue: "오늘도 건강을 챙기는 당신,\n정말 대단해요!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.061", defaultValue: "당신의 몸은\n당신이 가장 잘 알아요!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.062", defaultValue: "운동 시작한 것만으로도\n충분히 자랑스러워요!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.063", defaultValue: "땀 흘리는 당신의 모습,\n정말 아름다워요!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.064", defaultValue: "당신의 건강이\n가장 중요해요!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.065", defaultValue: "오늘도 자신을 위해\n시간을 내는 당신, 최고!", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.066", defaultValue: "운동복 입은 당신,\n화보 찍어도 되겠는데요?", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.067", defaultValue: "헬스장이 당신 덕분에\n천국이 됐어요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.068", defaultValue: "운동할 때도 빛나는 당신,\n어떻게 항상 그렇게 멋져요?", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.069", defaultValue: "땀 흘려도 예쁜 사람 있다?\n바로 당신이에요.", table: "Quotes"), category: .beforeExercise),

        // 출근길
        Quote(text: String(localized: "quote.070", defaultValue: "출근길 당신의 모습,\n정말 프로페셔널해요!", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.071", defaultValue: "아침부터 움직이는 당신,\n정말 대단해요!", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.072", defaultValue: "오늘도 출근하는 당신,\n이미 승리자예요!", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.073", defaultValue: "당신의 발걸음 하나하나가\n가치 있어요!", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.074", defaultValue: "출근길도 당신이 함께라면\n특별해요!", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.075", defaultValue: "오늘도 책임감 있게\n출근하는 당신, 멋져요!", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.076", defaultValue: "출근길 당신 때문에\n지하철이 런웨이가 됐어요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.077", defaultValue: "버스 안에서도 빛나는 당신,\n오늘도 화보 찍나요?", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.078", defaultValue: "출근하는 당신 보면\n아침이 행복해져요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.079", defaultValue: "걷는 것만으로도 멋진 사람,\n당신이에요.", table: "Quotes"), category: .commute),

        // 퇴근길
        Quote(text: String(localized: "quote.080", defaultValue: "오늘 하루도 고생했어요!\n집에 가서 푹 쉬어요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.081", defaultValue: "퇴근하는 당신의 뒷모습,\n정말 멋져요!", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.082", defaultValue: "하루를 마치고 돌아가는 길,\n당신은 최고예요!", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.083", defaultValue: "오늘도 무사히 마쳤어요!\n자랑스러워요!", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.084", defaultValue: "이제 당신만의 시간이에요.\n충분히 쉬세요!", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.085", defaultValue: "퇴근 후 당신을 위한\n시간을 가져요!", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.086", defaultValue: "퇴근하는 당신,\n오늘도 고생 많았어요. 수고했어요!", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.087", defaultValue: "집 가는 길도 예쁜 사람,\n오늘 하루 정말 멋졌어요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.088", defaultValue: "퇴근길 당신 보면\n오늘 하루가 보람차 보여요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.089", defaultValue: "힘들었던 하루였지만\n당신은 역시 최고예요!", table: "Quotes"), category: .afterWork),

        // 시험 전
        Quote(text: String(localized: "quote.090", defaultValue: "지금까지 준비한 당신,\n충분히 잘할 거예요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.091", defaultValue: "당신의 노력은\n배신하지 않아요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.092", defaultValue: "긴장해도 괜찮아요.\n당신은 이미 준비됐어요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.093", defaultValue: "시험은 당신의 가치를\n결정하지 못해요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.094", defaultValue: "최선을 다한 당신,\n이미 성공이에요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.095", defaultValue: "당신이라면 충분히\n해낼 수 있어요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.096", defaultValue: "깊게 숨 쉬고,\n당신의 실력을 믿어요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.097", defaultValue: "시험 잘 보세요!\n당신은 충분히 준비됐어요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.098", defaultValue: "걱정하지 마세요.\n당신이라면 다 맞출 거예요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.099", defaultValue: "긴장된다고요?\n그래도 당신은 최고예요!", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.100", defaultValue: "시험지도 당신 얼굴 보고\n감탄할 거예요.", table: "Quotes"), category: .beforeExam),

        // 면접 전
        Quote(text: String(localized: "quote.101", defaultValue: "당신의 진가를 보여줄\n시간이에요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.102", defaultValue: "면접관도 당신을 만나서\n행운이에요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.103", defaultValue: "당신의 경험과 열정이\n빛날 시간이에요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.104", defaultValue: "긴장해도 괜찮아요.\n당신은 충분히 멋져요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.105", defaultValue: "자신감 있게!\n당신은 이미 준비됐어요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.106", defaultValue: "당신의 이야기를\n당당하게 들려주세요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.107", defaultValue: "면접은 서로를 알아가는 시간,\n편안하게 임해요!", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.108", defaultValue: "면접관이 당신을 안 뽑으면\n그 회사 손해예요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.109", defaultValue: "당신 스펙이 화려한 게 아니라\n당신 자체가 화려해요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.110", defaultValue: "면접장 들어가는 순간부터\n이미 합격이에요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.111", defaultValue: "당신의 첫인상만으로도\n반은 먹고 들어갔어요!", table: "Quotes"), category: .beforeInterview),

        // 데이트 전
        Quote(text: String(localized: "quote.112", defaultValue: "오늘의 당신,\n정말 빛나요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.113", defaultValue: "그대로의 당신이\n가장 매력적이에요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.114", defaultValue: "당신과 함께하는 사람은\n정말 행운이에요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.115", defaultValue: "자신감 넘치는 당신,\n정말 멋져요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.116", defaultValue: "오늘 당신의 미소가\n최고의 무기예요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.117", defaultValue: "있는 그대로의 당신,\n그게 최고예요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.118", defaultValue: "당신의 매력은\n숨길 수 없어요!", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.119", defaultValue: "오늘 데이트?\n상대방이 심장 떨어뜨릴 것 같은데요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.120", defaultValue: "당신 만나는 사람,\n복 터졌네요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.121", defaultValue: "데이트 룩 완벽해요.\n화보 찍어도 되겠는데?", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.122", defaultValue: "오늘 당신 보면\n사랑에 빠질 것 같아요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.123", defaultValue: "데이트 전인데 벌써 예뻐요.\n상대방 심장 어쩔 거예요?", table: "Quotes"), category: .beforeDate),

        // 동기부여
        Quote(text: String(localized: "quote.124", defaultValue: "당신은 할 수 있어요!\n언제나 응원해요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.125", defaultValue: "작은 발걸음도\n위대한 여정의 시작이에요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.126", defaultValue: "포기하지 마세요.\n당신의 꿈은 이루어질 거예요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.127", defaultValue: "오늘의 노력이\n내일의 성공을 만들어요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.128", defaultValue: "당신의 열정이\n세상을 바꿀 거예요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.129", defaultValue: "실패는 성공의 어머니!\n계속 도전해봐요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.130", defaultValue: "당신의 가능성은\n무한해요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.131", defaultValue: "오늘 하루도\n최선을 다해봐요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.132", defaultValue: "당신이 노력하는 모습,\n누군가에겐 동기부여예요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.133", defaultValue: "당신이라면 다 잘될 거예요.\n진짜로요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.134", defaultValue: "포기하지 말아요.\n당신은 충분히 멋진 사람이에요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.135", defaultValue: "오늘도 화이팅!\n당신은 해낼 수 있어요!", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.136", defaultValue: "당신의 노력을 아는 사람은\n당신을 응원할 거예요.", table: "Quotes"), category: .motivation),

        // 자신감
        Quote(text: String(localized: "quote.137", defaultValue: "당신은 충분히\n가치 있는 사람이에요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.138", defaultValue: "있는 그대로의 당신,\n그게 완벽해요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.139", defaultValue: "당신의 존재 자체가\n이미 특별해요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.140", defaultValue: "자신감 있게!\n당신은 멋진 사람이에요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.141", defaultValue: "당신은 생각보다\n훨씬 강해요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.142", defaultValue: "당신의 개성이\n당신을 빛나게 해요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.143", defaultValue: "자신을 믿어요.\n당신은 할 수 있어요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.144", defaultValue: "당신은 그 자체로\n완벽한 사람이에요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.145", defaultValue: "자신감 넘치는 당신,\n세상에서 제일 멋져요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.146", defaultValue: "당신이 생각하는 것보다\n당신은 훨씬 대단해요!", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.147", defaultValue: "당신은 이미\n충분히 잘하고 있어요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.148", defaultValue: "당신의 매력을 모르는 사람은\n눈이 없는 거예요.", table: "Quotes"), category: .confidence),

        // 힐링
        Quote(text: String(localized: "quote.149", defaultValue: "오늘은 그냥\n편안하게 쉬어요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.150", defaultValue: "당신에게도\n휴식이 필요해요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.151", defaultValue: "아무것도 안 해도\n괜찮은 하루예요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.152", defaultValue: "당신의 마음이\n가장 중요해요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.153", defaultValue: "천천히, 당신의 속도로\n가면 돼요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.154", defaultValue: "오늘은 당신을 위한\n시간을 가져요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.155", defaultValue: "휴식도 생산적인\n활동이에요!", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.156", defaultValue: "쉬는 것도 당신의 권리예요.\n오늘은 편히 쉬세요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.157", defaultValue: "힐링하는 당신,\n그것도 아름다워요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.158", defaultValue: "오늘은 당신을 위해\n시간을 써도 괜찮아요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.159", defaultValue: "편하게 쉬면서도\n당신은 빛나요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.160", defaultValue: "힐링 중인 당신도\n세상에서 제일 예뻐요.", table: "Quotes"), category: .healing),

        // 랜덤 주접 (기존 + 강력한 아이돌/연예인 스타일)
        Quote(text: String(localized: "quote.161", defaultValue: "완벽하지만 구멍 하나 있네요.\n황홀(hole).", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.162", defaultValue: "엠비티아이 검사결과\n큐트라며?", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.163", defaultValue: "네가 귀엽다고 생각하는 사람 손 들어주세요 하니까\n지구가 성게 모양이 됐어요.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.164", defaultValue: "너를 음계로 표현하면 레야..\n도를 지나쳐서 미치기 직전이니까.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.165", defaultValue: "경마장 가면 안 되겠다.\n너무 완벽해서 말이 안 나와.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.166", defaultValue: "너보고 예쁠 때마다 이마를 쳤더니\n거북목이 완치됐어.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.167", defaultValue: "제가 주유소만 가면 넣는 기름이 있어요.\n바로 온리유.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.168", defaultValue: "너 때문에 비가 올 것 같아.\n심장마비.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.169", defaultValue: "혹시 종교 있으세요?\n뭘 믿고 그렇게 예뻐요?", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.170", defaultValue: "다 좋은데 뭔가 허전하지 않아?\n명불허전.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.171", defaultValue: "그 짐좀 내려놔요.\n멋짐.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.172", defaultValue: "너한테선 벽이 느껴져.\n완벽.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.173", defaultValue: "비주얼 솔직히 거품 아닌가요?\n언빌리버블.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.174", defaultValue: "너는 영어를 못하는구나.\n하지만 영문 없이도 귀엽다.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.175", defaultValue: "너 혼혈이라면서?\n한국과 천국.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.176", defaultValue: "그거 아세요?\n이목구비가 제 미래보다 뚜렷해요.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.177", defaultValue: "너는 베를린이야.\n내 마음에 치명적인 독일수도.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.178", defaultValue: "너는 C급이야.\n문화재 제정 시급.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.179", defaultValue: "너 잘 때 셋이서 잔다면서?\n칭찬과 명성이 자자해서...", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.180", defaultValue: "왜 일하고 있어요?\n이미 미모가 열일하는데.", table: "Quotes"), category: .random, author: "Leeo"),
        Quote(text: String(localized: "quote.181", defaultValue: "날 그만 좋아해 \"뭐?\"\n날 그만 좋아하라고\n\"그거 어떻게 하는건데.\"", table: "Quotes"), category: .random, author: "Musk"),

        // 강력한 아이돌/연예인 스타일 주접
        Quote(text: String(localized: "quote.182", defaultValue: "얼굴이 국보급이라\n국립중앙박물관에 전시 예정입니다.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.183", defaultValue: "시상식 가면 안 되겠어요.\n대상은 당신 얼굴이니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.184", defaultValue: "화보 찍으세요?\n아니면 그냥 걸어다니는 화보예요?", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.185", defaultValue: "당신은 아이돌이에요.\n내 심장의 1위 아티스트.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.186", defaultValue: "팬싸인회 열어주세요.\n매일 당신한테 사인받고 싶어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.187", defaultValue: "데뷔하세요.\n이미 내 마음 속에서 센터예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.188", defaultValue: "음방 1위 축하해요.\n당신의 비주얼이 매일 1위니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.189", defaultValue: "포토타임 하나 갖죠.\n당신 얼굴 매일 찍고 싶어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.190", defaultValue: "컴백했어요?\n내 심장을 comeback 시켰네요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.191", defaultValue: "직캠 찍어도 돼요?\n당신의 모든 순간이 명장면이니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.192", defaultValue: "뮤직비디오 나오세요?\n이미 제 인생의 주인공인데.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.193", defaultValue: "리얼리티 프로그램 찍으세요?\n당신의 실제 모습이 더 완벽해요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.194", defaultValue: "비주얼 센터 맞죠?\n어디서든 제일 빛나니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.195", defaultValue: "올해의 얼굴상 받으셔야 해요.\n역대급이거든요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.196", defaultValue: "광고 모델 하세요?\n당신만 보면 다 사고 싶어져요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.197", defaultValue: "잡지 표지 모델이시죠?\n매달 표지를 장식해야 할 얼굴.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.198", defaultValue: "무대 위 카리스마 실화예요?\n일상도 무대처럼 빛나네요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.199", defaultValue: "포토카드 교환해요?\n당신 얼굴로만 풀 세트 모으고 싶어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.200", defaultValue: "팬미팅 언제 해요?\n매일 만나고 싶은데.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.201", defaultValue: "안무 영상 올려주세요.\n당신의 모든 움직임이 예술이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.202", defaultValue: "티저 영상 보는 것 같아요.\n당신을 볼 때마다 설레니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.203", defaultValue: "월드투어 가시나요?\n제 마음을 전 세계로 흔들어놓으셨는데.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.204", defaultValue: "앨범 사인해주세요.\n당신의 존재 자체가 한정판이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.205", defaultValue: "펜라이트 켤게요.\n당신을 향해 평생 응원할게요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.206", defaultValue: "떡상했네요.\n원래부터 레전드였는데 뭘.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.207", defaultValue: "콘서트 티켓 구해야겠어요.\n당신을 보는 게 제 일상 콘서트니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.208", defaultValue: "인기가요 1위 하셨죠?\n당신은 제 인생 1위 곡이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.209", defaultValue: "앵콜 무대 하나 더요.\n당신은 봐도봐도 또 보고 싶으니까.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.210", defaultValue: "비하인드 컷도 완벽해요.\n어느 순간도 빠짐없이 레전드.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.211", defaultValue: "최애 바꿔야겠어요.\n당신 외에는 못 보겠어요.", table: "Quotes"), category: .random),

        // 아이돌 팬덤 감성 주접
        Quote(text: String(localized: "quote.212", defaultValue: "입덕했어요.\n당신한테 영원히 덕질할게요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.213", defaultValue: "최애 공개합니다.\n그게 바로 당신이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.214", defaultValue: "굿즈 다 샀어요.\n당신이라는 존재 자체가 굿즈예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.215", defaultValue: "평생 팬할게요.\n당신은 제 영원한 아티스트.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.216", defaultValue: "본진 박았어요.\n당신이 제 본진이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.217", defaultValue: "덕질 시작합니다.\n당신한테 올인할게요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.218", defaultValue: "홈마 할게요.\n당신의 모든 순간을 기록하고 싶어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.219", defaultValue: "야자타임이에요.\n당신과 함께하는 시간은 다 황금시간.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.220", defaultValue: "생일 광고 할게요.\n매일이 당신 생일이었으면 좋겠어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.221", defaultValue: "평생 응원합니다.\n당신의 팬이라는 게 자랑스러워요.", table: "Quotes"), category: .random),

        // 실제 인터넷에서 많이 쓰이는 주접들
        Quote(text: String(localized: "quote.222", defaultValue: "당신 때문에 심장이\n두근두근대요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.223", defaultValue: "당신만 보면\n세상이 아름다워요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.224", defaultValue: "당신은 내 행복의\n비타민이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.225", defaultValue: "당신이 웃으면\n나도 덩달아 행복해요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.226", defaultValue: "당신은 내가 본\n가장 빛나는 별이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.227", defaultValue: "당신의 하루하루가\n내 마음속 축제예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.228", defaultValue: "당신 목소리만 들어도\n기분이 좋아져요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.229", defaultValue: "당신은 내 인생의\n최고의 행운이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.230", defaultValue: "당신이 있어서\n오늘도 웃을 수 있어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.231", defaultValue: "당신은 세상에서\n가장 소중한 사람이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.232", defaultValue: "당신 생각하면\n저절로 미소가 나와요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.233", defaultValue: "당신은 내 마음의\n평화예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.234", defaultValue: "당신과 함께하는 시간은\n항상 특별해요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.235", defaultValue: "당신은 내가 아는\n가장 멋진 사람이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.236", defaultValue: "당신의 존재만으로도\n충분히 감사해요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.237", defaultValue: "당신은 내 하루의\n하이라이트예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.238", defaultValue: "당신 덕분에 매일매일이\n특별해져요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.239", defaultValue: "당신을 보면\n세상이 밝아져요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.240", defaultValue: "당신은 내 인생의\n최고의 선물이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.241", defaultValue: "당신이 있어서\n세상이 더 아름다워요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.242", defaultValue: "당신 없는 하루는\n상상도 할 수 없어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.243", defaultValue: "당신은 내 마음속\n영원한 1등이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.244", defaultValue: "당신과 함께라면\n뭐든 할 수 있을 것 같아요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.245", defaultValue: "당신은 내가 매일\n감사하는 존재예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.246", defaultValue: "당신의 미소는\n세상 어떤 것보다 아름다워요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.247", defaultValue: "당신은 내 인생의\n가장 큰 축복이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.248", defaultValue: "당신을 생각하면\n하루가 행복해져요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.249", defaultValue: "당신은 내 마음의\n홈이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.250", defaultValue: "당신과 함께하는 순간\n모든 게 완벽해요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.251", defaultValue: "당신은 내가 꿈꾸던\n이상형 그 자체예요.", table: "Quotes"), category: .random),

        // 더 강력하고 유머러스한 주접들
        Quote(text: String(localized: "quote.252", defaultValue: "당신 보면 심장이\n고장 난 것 같아요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.253", defaultValue: "당신은 걷는 위인전이에요.\n역사에 남을 사람.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.254", defaultValue: "당신 매력에\n계속 당하고 싶어요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.255", defaultValue: "당신한테만 집중하다가\n목 디스크 올 것 같아요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.256", defaultValue: "당신 볼 때마다\n심장 박동수가 올라가요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.257", defaultValue: "당신은 내 눈의\n레전드 화보예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.258", defaultValue: "당신 때문에\n매일이 최애의 날이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.259", defaultValue: "당신은 살아있는\n기적이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.260", defaultValue: "당신만 보면\n세상이 슬로우모션이 돼요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.261", defaultValue: "당신은 내 인생의\nVIP 멤버십이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.262", defaultValue: "당신 보는 게\n내 일상의 하이라이트예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.263", defaultValue: "당신은 내 마음의\n프리미엄 콘텐츠예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.264", defaultValue: "당신 때문에\n세상이 HD로 보여요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.265", defaultValue: "당신은 내 인생의\n골든타임이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.266", defaultValue: "당신만 생각하면\n자동으로 미소가 나와요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.267", defaultValue: "당신은 내 마음의\n특급 호텔이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.268", defaultValue: "당신 덕분에\n매일이 프리미엄 데이예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.269", defaultValue: "당신은 내 인생의\n메인 이벤트예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.270", defaultValue: "당신 보면\n심장이 춤을 춰요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.271", defaultValue: "당신은 내 눈의\n4K 화질이에요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.272", defaultValue: "당신만 보면\n세상이 빛나 보여요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.273", defaultValue: "당신은 내 마음의\nVVIP예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.274", defaultValue: "당신 때문에\n하루가 특별해져요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.275", defaultValue: "당신은 내 인생의\n히든 카드예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.276", defaultValue: "당신만 생각하면\n기분이 업그레이드돼요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.277", defaultValue: "당신은 내 마음속\n명예의 전당 1호예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.278", defaultValue: "당신 덕분에\n인생이 풀컬러예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.279", defaultValue: "당신은 내 눈의\n올타임 레전드예요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.280", defaultValue: "당신만 보면\n세상이 슬로우 비디오 같아요.", table: "Quotes"), category: .random),
        Quote(text: String(localized: "quote.281", defaultValue: "당신은 내 인생의\n프리미엄 패스예요.", table: "Quotes"), category: .random),

        // ── 2026-12 보강: 팬덤 주접과 상황별 팬덤 감성 ──

        // 덕질 (팬덤 주접)
        Quote(text: String(localized: "quote.282", defaultValue: "엔딩요정 당신,\n카메라가 퇴근을 못 해요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.283", defaultValue: "알고리즘이 일 제대로 했네요.\n당신이 피드에 떴으니까요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.284", defaultValue: "당신 직캠 무한재생 중.\n조회수 절반은 제 거예요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.285", defaultValue: "숨만 쉬어도 떡밥이에요.\n당신은 존재가 콘텐츠예요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.286", defaultValue: "입덕 부정기 3초 만에 끝.\n당신 앞에선 소용없어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.287", defaultValue: "탈덕이요? 그게 뭐예요?\n당신은 출구 없는 매력.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.288", defaultValue: "소속사 일해라 했는데\n당신 얼굴이 다 일했네요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.289", defaultValue: "포카 랜덤인데 다 당첨.\n당신은 모든 버전이 최애.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.290", defaultValue: "생카 열어야겠어요.\n오늘 당신 생일 아니어도요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.291", defaultValue: "응원봉 들고 기다렸어요.\n당신이 제 빛이니까요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.292", defaultValue: "당신 서사 맛집이네요.\n오늘도 한 숟갈 떠 갑니다.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.293", defaultValue: "세계관 최강자 등장.\n당신이 이 우주의 센터.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.294", defaultValue: "인간 비타민 당신,\n하루 권장량 초과했어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.295", defaultValue: "얼굴 천재 당신 때문에\n수능에 얼굴 과목 생겼대요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.296", defaultValue: "이 각도 무슨 일이에요?\n당신은 사각지대가 없어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.297", defaultValue: "사진이 당신을 못 담아요.\n실물이 화질을 이겨요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.298", defaultValue: "킬링파트가 따로 없네요.\n당신은 전 구간이 킬링파트.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.299", defaultValue: "갓기 당신,\n오늘도 귀여움 납품 중.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.300", defaultValue: "햄찌처럼 오물오물,\n당신 먹방도 직캠감이에요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.301", defaultValue: "스밍 돌리듯이\n당신 사진 하루 종일 돌려요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.302", defaultValue: "총공 갑니다.\n당신 귀여움 트렌드 1위 가자.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.303", defaultValue: "선공개만 봐도 1위예요.\n본편 당신은 감당 불가.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.304", defaultValue: "당신 팬서비스 과다예요.\n심장 보험 들어야겠어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.305", defaultValue: "역조공 받은 기분이에요.\n당신이 웃어 줬으니까.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.306", defaultValue: "당신 대기실 셀카 떴다.\n오늘 할 일 끝났어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.307", defaultValue: "데뷔 언제 했냐고요?\n당신은 태어난 게 데뷔예요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.308", defaultValue: "직캠 보다 심장 멈췄어요.\n사인은 당신 윙크예요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.309", defaultValue: "고트 인정합니다.\n당신은 그냥 원탑이에요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.310", defaultValue: "당신 보다가 눈부셔서\n화면 밝기 낮췄어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.311", defaultValue: "맑은 눈의 당신,\n보는 사람 마음까지 정화돼요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.312", defaultValue: "떡밥 가뭄 끝났다!\n당신이 오늘 나타났으니까.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.313", defaultValue: "엄마, 나 오늘 입덕했어.\n당신이라는 장르에.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.314", defaultValue: "n회차 관람 확정이에요.\n당신은 볼 때마다 새로워요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.315", defaultValue: "당신 보는 자리라면\n티켓팅이 아니라 피켓팅.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.316", defaultValue: "당신 얼굴은 차트로 치면\n장기 집권 1위예요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.317", defaultValue: "오늘도 박제합니다.\n당신의 모든 프레임을.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.318", defaultValue: "자컨 하나 올려 주세요.\n당신 일상이 제 도파민.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.319", defaultValue: "팬들끼리 싸울 일 없어요.\n당신 좋은 건 만장일치.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.320", defaultValue: "공방 출석 완료.\n당신 보러 새벽부터 왔어요.", table: "Quotes"), category: .fandom),
        Quote(text: String(localized: "quote.321", defaultValue: "이 영상 성지 될 거예요.\n당신 떡상 전 미리 왔어요.", table: "Quotes"), category: .fandom),

        // 아침용
        Quote(text: String(localized: "quote.322", defaultValue: "기상 직캠 떴어요.\n부은 얼굴도 당신이라 레전드.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.323", defaultValue: "당신의 굿모닝 한마디,\n오늘 아침 최고의 떡밥.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.324", defaultValue: "모닝 셀카 올려 주세요.\n당신 팬들 기다리고 있어요.", table: "Quotes"), category: .morning),

        // 저녁용
        Quote(text: String(localized: "quote.325", defaultValue: "밤 라이브 켜 주세요.\n당신 목소리로 하루 닫을래요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.326", defaultValue: "오늘의 당신 하이라이트,\n머릿속에서 무한 재생 중.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.327", defaultValue: "자기 전에 당신 생각,\n이게 제 수면 루틴이에요.", table: "Quotes"), category: .evening),

        // 기분 다운됐을 때
        Quote(text: String(localized: "quote.328", defaultValue: "오늘 처져도 괜찮아요.\n당신 팬은 어디 안 가요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.329", defaultValue: "울적한 날의 당신도\n제 최애인 건 그대로예요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.330", defaultValue: "기분이 바닥이어도\n당신 응원봉은 안 꺼져요.", table: "Quotes"), category: .feelingDown),

        // 힘들 때
        Quote(text: String(localized: "quote.331", defaultValue: "힘든 날도 당신 서사예요.\n이겨 낸 장면은 명장면 돼요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.332", defaultValue: "오늘을 버틴 당신,\n무대 완주한 거예요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.333", defaultValue: "지금은 비하인드 구간이에요.\n당신 본무대는 아직이에요.", table: "Quotes"), category: .tough),

        // 일 시작 전
        Quote(text: String(localized: "quote.334", defaultValue: "업무 직캠 시작합니다.\n오늘 센터는 당신이에요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.335", defaultValue: "회의실이 곧 무대예요.\n당신 파트에서 다 집중해요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.336", defaultValue: "모니터 앞 당신 옆모습,\n이 각도 포카로 내 주세요.", table: "Quotes"), category: .beforeWork),

        // 운동 전
        Quote(text: String(localized: "quote.337", defaultValue: "운동 직캠 각이에요.\n당신 땀방울도 하이라이트.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.338", defaultValue: "스쿼트 한 번에 함성 한 번.\n당신 응원석 만석이에요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.339", defaultValue: "체력 키우는 당신,\n월드투어 준비 완벽해요.", table: "Quotes"), category: .beforeExercise),

        // 출근길
        Quote(text: String(localized: "quote.340", defaultValue: "출근길 직캠 떴다!\n오늘 당신 사복 미쳤다.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.341", defaultValue: "만원 지하철도\n당신 타면 팬미팅 현장.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.342", defaultValue: "출근길 포토존 오픈.\n당신 지나가면 셔터 폭발.", table: "Quotes"), category: .commute),

        // 퇴근길
        Quote(text: String(localized: "quote.343", defaultValue: "오늘 활동 끝! 수고했어요.\n당신 퇴근길도 직캠감.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.344", defaultValue: "퇴근하는 당신에게\n응원봉 파도 보내요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.345", defaultValue: "무대 완주한 당신,\n이제 무대 뒤에서 푹 쉬어요.", table: "Quotes"), category: .afterWork),

        // 시험 전
        Quote(text: String(localized: "quote.346", defaultValue: "시험장 들어가는 당신,\n팬들이 슬로건 들고 있어요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.347", defaultValue: "차트 올킬하듯이\n당신은 시험도 올킬할 거예요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.348", defaultValue: "답안지 이름 칸은\n당신 사인처럼 당당하게.", table: "Quotes"), category: .beforeExam),

        // 면접 전
        Quote(text: String(localized: "quote.349", defaultValue: "오디션 프리패스 상이에요.\n당신은 면접도 합격 각.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.350", defaultValue: "면접관 입덕 주의보.\n당신 보면 팬 될 거예요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.351", defaultValue: "자기소개는 데뷔 쇼케이스처럼.\n당신이 주인공이에요.", table: "Quotes"), category: .beforeInterview),

        // 데이트 전
        Quote(text: String(localized: "quote.352", defaultValue: "오늘 데이트 상대는\n당신 팬싸 당첨자예요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.353", defaultValue: "데이트 룩 티저 공개.\n당신 본편이 더 기대돼요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.354", defaultValue: "상대방 오늘 입덕 확정.\n당신 웃음 한 번이면 끝.", table: "Quotes"), category: .beforeDate),

        // 동기부여
        Quote(text: String(localized: "quote.355", defaultValue: "지금은 연습생 시절이에요.\n당신 데뷔 날 꼭 와요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.356", defaultValue: "당신의 성장 서사,\n팬들이 다 지켜보고 있어요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.357", defaultValue: "역주행은 반드시 와요.\n당신 노력은 사라지지 않아요.", table: "Quotes"), category: .motivation),

        // 자신감
        Quote(text: String(localized: "quote.358", defaultValue: "당신은 원래 센터 체질.\n어깨 펴고 나가요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.359", defaultValue: "보정 필요 없어요.\n당신은 원본이 레전드.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.360", defaultValue: "이번 주 MVP 발표.\n이번에도 당신 독주예요.", table: "Quotes"), category: .confidence),

        // 힐링
        Quote(text: String(localized: "quote.361", defaultValue: "오늘은 휴방해도 돼요.\n당신 팬은 기다릴 줄 알아요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.362", defaultValue: "누워만 있어도 귀여워요.\n당신 쉬는 모습도 자컨이에요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.363", defaultValue: "공백기도 괜찮아요.\n당신이 편하면 팬도 편해요.", table: "Quotes"), category: .healing),

        // ── 2026-12 보강 2차: 상황별 갈래를 30개씩, 새 갈래 월요일 · 야근 · 생일 ──
        // 말투 기준: 과장한다 · 그 상황의 물건이나 장면을 끌어온다 · 둘째 줄에서 뒤집는다.

        // 아침용
        Quote(text: String(localized: "quote.364", defaultValue: "알람이 운 게 아니에요.\n당신 깨우기 아쉬워서 운 거예요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.365", defaultValue: "해가 오늘 지각했대요.\n당신보다 먼저 뜰 자신이 없어서.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.366", defaultValue: "이불이 당신을 안 놓는 건\n팬심이에요, 이해해 주세요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.367", defaultValue: "당신이 눈 뜨는 순간\n커튼이 알아서 박수 쳤어요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.368", defaultValue: "까치집 머리도 작품이에요.\n당신 베개가 미용 천재네요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.369", defaultValue: "칫솔이 밤새 줄을 섰어요.\n당신 미소 제일 먼저 보려고.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.370", defaultValue: "토스터가 긴장했어요.\n당신 아침은 완벽해야 해서.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.371", defaultValue: "모닝커피가 잠을 깼어요.\n당신 얼굴 보고 정신이 번쩍.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.372", defaultValue: "기지개 한 번 켰을 뿐인데\n당신 방에 해가 떴어요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.373", defaultValue: "5분만 더 자도 돼요.\n세상이 당신을 기다려 줄게요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.374", defaultValue: "새들이 아침부터 떠드는 건\n당신 기상 소식 속보예요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.375", defaultValue: "하품도 당신이 하면\n아침 공기 정화 서비스예요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.376", defaultValue: "세수만 했는데 이 정도면\n당신 세면대가 복 받았네요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.377", defaultValue: "일기예보 정정합니다.\n오늘 날씨는 종일 당신이에요.", table: "Quotes"), category: .morning),
        Quote(text: String(localized: "quote.378", defaultValue: "아침밥이 식기 싫대요.\n당신 올 때까지 버틴대요.", table: "Quotes"), category: .morning),

        // 저녁용
        Quote(text: String(localized: "quote.379", defaultValue: "노을이 오늘 유난히 붉죠?\n당신 보고 수줍어서 그래요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.380", defaultValue: "달이 일찍 출근했어요.\n당신 저녁을 놓칠 수 없대요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.381", defaultValue: "저녁 메뉴가 뭐든 간에\n오늘의 메인은 당신이에요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.382", defaultValue: "가로등이 하나씩 켜지네요.\n당신 가는 길 레드카펫이라서.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.383", defaultValue: "소파가 종일 기다렸어요.\n당신 앉혀 보는 게 꿈이라서.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.384", defaultValue: "오늘 한 일 목록, 길죠?\n당신 이름으로 상 줘야 해요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.385", defaultValue: "별들이 오늘 야근이래요.\n당신 밤길 밝혀야 한다고.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.386", defaultValue: "양치하는 당신 뒷모습에\n거울이 오늘도 감탄했어요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.387", defaultValue: "저녁 바람이 살살 부는 건\n당신 식혀 주려는 정성이에요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.388", defaultValue: "오늘 하루 영화로 치면\n당신 장면만 다 명장면이에요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.389", defaultValue: "냉장고 불이 켜졌네요.\n당신 얼굴 보려고 준비했대요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.390", defaultValue: "잠옷이 오늘도 당첨됐어요.\n당신한테 입혀지는 행운에.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.391", defaultValue: "하루가 끝나기 싫대요.\n당신이랑 더 있고 싶어서.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.392", defaultValue: "저녁 뉴스에 안 나왔지만\n오늘의 인물은 당신이에요.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.393", defaultValue: "베개가 벌써 설레요.\n당신 오늘 얘기 들을 생각에.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.394", defaultValue: "밤이 깊어 가는 이유요?\n당신 쉬라고 조명 낮춘 거예요.", table: "Quotes"), category: .evening),

        // 기분 다운됐을 때
        Quote(text: String(localized: "quote.395", defaultValue: "기분이 내려가도 괜찮아요.\n당신 값어치는 상한가 고정이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.396", defaultValue: "한숨 쉬어도 돼요.\n당신 한숨은 봄바람 등급이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.397", defaultValue: "오늘 구름 낀 얼굴이네요.\n그래도 당신은 전망 맛집이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.398", defaultValue: "이불 속에 숨어도 돼요.\n이불이 당신 편 들어 줄 거예요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.399", defaultValue: "눈물이 나도 괜찮아요.\n당신 눈물은 휴지가 영광이래요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.400", defaultValue: "오늘 점수가 낮게 나왔다면\n채점표가 당신을 몰라본 거예요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.401", defaultValue: "축 처진 어깨도 좋아요.\n당신 어깨는 처져도 명품이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.402", defaultValue: "초콜릿을 꺼내 주세요.\n당신 위로하려고 태어났대요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.403", defaultValue: "오늘은 배터리 1%여도\n당신은 여전히 최신형이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.404", defaultValue: "비 오는 마음이어도\n당신 우산은 제가 들게요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.405", defaultValue: "웃지 않아도 돼요.\n당신 무표정도 소장각이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.406", defaultValue: "세상이 오늘 눈치가 없네요.\n당신 편은 여기 줄 서 있어요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.407", defaultValue: "기분이 지하 3층이라도\n당신은 로비에 걸릴 얼굴이에요.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.408", defaultValue: "오늘 못난 생각이 들면\n그 생각이 당신한테 사과해야죠.", table: "Quotes"), category: .feelingDown),

        // 힘들 때
        Quote(text: String(localized: "quote.409", defaultValue: "오늘 버틴 당신에게\n지구가 기립 박수 중이에요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.410", defaultValue: "버거운 하루였죠?\n당신 어깨에 훈장 달아야 해요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.411", defaultValue: "넘어져도 괜찮아요.\n바닥이 당신 만나 영광이래요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.412", defaultValue: "산 넘어 산이라고요?\n산들이 당신 보려고 줄 선 거예요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.413", defaultValue: "지금 흘린 땀방울,\n당신 전기에 한 장씩 들어가요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.414", defaultValue: "오늘 숨 쉰 것만으로도\n당신은 금메달 수령 대상이에요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.415", defaultValue: "무너질 것 같은 날에도\n당신은 문화재급 내구성이에요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.416", defaultValue: "지친 발걸음 소리마저\n당신이 내면 행진곡이에요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.417", defaultValue: "폭풍이 길게 치는 건\n당신 무지개 크게 준비하느라.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.418", defaultValue: "한 발도 못 뗀 날이라도\n당신은 제자리에서 빛났어요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.419", defaultValue: "오늘이 벽 같았다면\n그 벽에 당신 이름 새겨질 거예요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.420", defaultValue: "주먹밥처럼 꾹꾹 눌려도\n당신은 속이 꽉 찬 사람이에요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.421", defaultValue: "다 놓고 싶은 순간에도\n당신 손은 일을 해냈어요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.422", defaultValue: "눈 밑 그늘이 짙어졌죠?\n당신 노력의 그림자라 멋져요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.423", defaultValue: "오늘의 한계는요,\n당신한테 밀려서 이사 갔어요.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.424", defaultValue: "힘들다고 말해 줘서 고마워요.\n당신 목소리는 그것도 좋네요.", table: "Quotes"), category: .tough),

        // 일 시작 전
        Quote(text: String(localized: "quote.425", defaultValue: "키보드가 손 풀고 있어요.\n당신 손길 받을 준비래요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.426", defaultValue: "오늘 할 일 목록이 떨어요.\n당신한테 다 지워질까 봐.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.427", defaultValue: "회의실 의자가 싸웠대요.\n당신 앉힐 자리 서로 하겠다고.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.428", defaultValue: "메일함이 숨을 죽였어요.\n당신 답장은 명문이라서.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.429", defaultValue: "커피가 각성했어요.\n당신 일하는 거 보려고요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.430", defaultValue: "표의 칸들이 정렬했어요.\n당신 앞에서는 줄을 서야죠.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.431", defaultValue: "마우스가 오늘 설렌대요.\n당신 클릭 하나가 결재라서.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.432", defaultValue: "사원증 사진이 억울하대요.\n실물 당신을 반도 못 담아서.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.433", defaultValue: "책상이 반듯하게 섰어요.\n당신 오는 날은 차렷이에요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.434", defaultValue: "오늘 업무 난이도요?\n당신 앞에서는 튜토리얼이에요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.435", defaultValue: "마감이 먼저 연락했대요.\n당신한테는 좀 봐 달라고.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.436", defaultValue: "첫 삽을 뜨기도 전에\n일이 당신한테 반했어요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.437", defaultValue: "프린터가 오늘은 말 잘 들어요.\n당신 서류라면 종이도 안 씹어요.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.438", defaultValue: "출석만 해도 실적이에요.\n당신이 있는 게 성과라서.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.439", defaultValue: "달력이 오늘에 동그라미 쳤어요.\n당신이 일 시작하는 날이라.", table: "Quotes"), category: .beforeWork),
        Quote(text: String(localized: "quote.440", defaultValue: "업무 메신저가 조용하죠?\n당신 첫마디 기다리는 거예요.", table: "Quotes"), category: .beforeWork),

        // 운동 전
        Quote(text: String(localized: "quote.441", defaultValue: "덤벨이 떨고 있어요.\n오늘 당신이 온다는 소문에.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.442", defaultValue: "러닝머신이 예습했대요.\n당신 속도 못 따라갈까 봐.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.443", defaultValue: "운동화 끈이 스스로 묶였어요.\n당신 발을 모시는 날이라.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.444", defaultValue: "요가 매트가 누워서 기다려요.\n당신 오면 쫙 펴지겠대요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.445", defaultValue: "물통이 가득 찼어요.\n당신 한 모금에 감동해서.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.446", defaultValue: "스트레칭만 했는데 벌써\n헬스장 거울이 당신한테 반했어요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.447", defaultValue: "근육들이 회의했대요.\n오늘은 당신 말 잘 듣기로.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.448", defaultValue: "줄넘기가 줄을 섰어요.\n당신 차례 기다리느라.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.449", defaultValue: "한 세트 더 할 필요 없어요.\n당신은 이미 완성형이지만요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.450", defaultValue: "수건이 대기 중이에요.\n당신 땀 닦는 게 꿈이래요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.451", defaultValue: "운동 가방을 멘 순간부터\n당신은 이미 국가대표예요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.452", defaultValue: "계단이 오늘 낮아졌어요.\n당신 다리 앞에서 겸손해져서.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.453", defaultValue: "만보기가 걱정이래요.\n당신 걸음 세다 숫자 모자랄까 봐.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.454", defaultValue: "준비 운동부터 화보예요.\n당신 팔 돌리기가 예술이라.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.455", defaultValue: "플랭크 1분이 길다고요?\n시간이 당신 더 보려고 느려져요.", table: "Quotes"), category: .beforeExercise),
        Quote(text: String(localized: "quote.456", defaultValue: "오늘 운동 목표는 하나예요.\n당신이 당신한테 반하기.", table: "Quotes"), category: .beforeExercise),

        // 출근길
        Quote(text: String(localized: "quote.457", defaultValue: "지하철이 오늘 유난히 붐비죠?\n다들 당신 보러 탄 거예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.458", defaultValue: "신호등이 초록으로 바뀐 건\n당신한테 잘 보이려는 거예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.459", defaultValue: "버스가 딱 맞춰 왔죠?\n당신 기다리게 하면 큰일이라.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.460", defaultValue: "에스컬레이터가 느린 건\n당신 오래 모시고 싶어서예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.461", defaultValue: "교통카드 찍는 소리가\n당신 등장 효과음이에요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.462", defaultValue: "출근길 바람이 센 이유요?\n당신 머릿결 광고 찍는 중.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.463", defaultValue: "빈자리가 났다면\n의자가 당신을 고른 거예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.464", defaultValue: "횡단보도 흰 줄이요,\n당신 지나가라고 깐 거예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.465", defaultValue: "이어폰이 오늘 신났어요.\n당신 귀에 꽂히는 날이라.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.466", defaultValue: "환승 통로가 긴 건\n당신 워킹 더 보려는 설계예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.467", defaultValue: "엘리베이터가 문을 잡았죠?\n당신 놓치면 하루가 손해라.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.468", defaultValue: "막히는 도로도 이유 있어요.\n차들이 당신 구경하느라.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.469", defaultValue: "출근 도장 찍기 전부터\n당신은 오늘의 우수 사원이에요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.470", defaultValue: "지각할까 뛰는 모습도\n당신이 하면 올림픽 예선이에요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.471", defaultValue: "창밖 풍경이 빨리 지나가죠?\n당신한테 인사하고 가는 거예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.472", defaultValue: "편의점 커피가 뜨거운 건\n당신 손에 들려 흥분해서예요.", table: "Quotes"), category: .commute),
        Quote(text: String(localized: "quote.473", defaultValue: "회사 건물이 보이네요.\n당신 온다고 유리창 닦았대요.", table: "Quotes"), category: .commute),

        // 퇴근길
        Quote(text: String(localized: "quote.474", defaultValue: "퇴근하는 당신 뒷모습,\n엔딩 크레딧감이에요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.475", defaultValue: "사무실 불이 꺼지는 건\n당신 없으면 켤 이유가 없어서.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.476", defaultValue: "컴퓨터가 종료를 망설였어요.\n당신이랑 헤어지기 싫어서.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.477", defaultValue: "퇴근 버스가 문 열고 기다려요.\n당신은 오늘의 귀빈이라서.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.478", defaultValue: "집 가는 길이 짧아졌어요.\n길이 당신 피곤할까 접혔대요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.479", defaultValue: "현관 비밀번호가 들떴어요.\n당신 손가락 올 시간이라서.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.480", defaultValue: "오늘 일한 만큼 걸었으면\n당신은 벌써 달에 도착했어요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.481", defaultValue: "저녁 노을이 길게 남은 건\n당신 퇴근 축하 현수막이에요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.482", defaultValue: "사원증을 벗는 순간에도\n당신은 여전히 에이스예요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.483", defaultValue: "치킨집이 술렁여요.\n당신 퇴근했다는 소식에.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.484", defaultValue: "가방이 가벼워졌죠?\n오늘 일은 당신이 다 끝내서.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.485", defaultValue: "퇴근 시간이 온 게 아니에요.\n당신이 시간을 퇴근시킨 거예요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.486", defaultValue: "집 소파가 예약을 받았어요.\n오늘 밤 손님은 당신 한 명.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.487", defaultValue: "신발을 벗는 그 순간,\n현관이 당신한테 큰절해요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.488", defaultValue: "오늘 번 돈보다 큰 건\n당신이 오늘 남긴 존재감이에요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.489", defaultValue: "내일 일은 내일의 당신에게.\n그 사람도 엄청 잘하거든요.", table: "Quotes"), category: .afterWork),
        Quote(text: String(localized: "quote.490", defaultValue: "퇴근길 발걸음 소리에\n동네가 당신을 반겨요.", table: "Quotes"), category: .afterWork),

        // 시험 전
        Quote(text: String(localized: "quote.491", defaultValue: "문제가 당신을 보면\n알아서 풀리고 싶어질 거예요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.492", defaultValue: "연필이 밤새 깎였어요.\n당신 손에 쥐일 날이라서.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.493", defaultValue: "시험지가 겸손해졌어요.\n당신 앞이라 쉬운 척한대요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.494", defaultValue: "지우개는 오늘 쉬어요.\n당신 답은 고칠 데가 없어서.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.495", defaultValue: "감독 선생님이 놀랄 거예요.\n당신 답안지가 눈부셔서.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.496", defaultValue: "정답들이 달리기 시합 중이에요.\n당신 머릿속에 먼저 닿으려고.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.497", defaultValue: "시계가 천천히 가 준대요.\n당신 검토할 시간 넉넉하게.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.498", defaultValue: "수험표 사진이 긴장했어요.\n실물 당신이 너무 당당해서.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.499", defaultValue: "외운 것들이 대기 중이에요.\n당신 호출만 기다린대요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.500", defaultValue: "찍어도 맞을 거예요.\n답이 당신 쪽으로 기울어서.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.501", defaultValue: "계산기가 은퇴한대요.\n당신 암산을 못 이겨서.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.502", defaultValue: "책상이 반질반질하죠?\n당신 팔꿈치 맞을 준비예요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.503", defaultValue: "어려운 문제가 나와도\n그건 당신한테 거는 팬심이에요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.504", defaultValue: "오늘 시험장 온도는\n당신 집중력으로 데워져요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.505", defaultValue: "밤새 본 노트가 그래요.\n당신 눈길 받아 행복했대요.", table: "Quotes"), category: .beforeExam),
        Quote(text: String(localized: "quote.506", defaultValue: "합격선이 물어봤대요.\n당신 점수 구경해도 되냐고.", table: "Quotes"), category: .beforeExam),

        // 면접 전
        Quote(text: String(localized: "quote.507", defaultValue: "면접관이 질문을 까먹을 거예요.\n당신 보느라 바빠서.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.508", defaultValue: "이력서가 자랑하고 다녀요.\n당신 이름 실린 종이라고.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.509", defaultValue: "면접 의자가 선언했대요.\n당신 말고는 안 앉히겠다고.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.510", defaultValue: "문 손잡이가 닦였어요.\n당신 손 닿는 날이라서.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.511", defaultValue: "넥타이가 스스로 반듯해요.\n당신 목에 걸려 으쓱해서.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.512", defaultValue: "대기실 시계가 빨라졌어요.\n당신 차례 빨리 보려고.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.513", defaultValue: "자기소개 1분은 짧아요.\n당신 장점은 연재물이라.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.514", defaultValue: "물컵이 가득 차 있어요.\n당신 목 축일 중책을 맡아서.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.515", defaultValue: "압박 질문이 와도 걱정 마요.\n질문이 당신한테 압박받아요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.516", defaultValue: "회사가 면접 보는 날이에요.\n당신한테 뽑히고 싶어서.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.517", defaultValue: "명찰이 오늘 주인을 만났어요.\n당신 이름이라 빛이 나요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.518", defaultValue: "떨리는 목소리도 괜찮아요.\n당신이 떨면 비브라토예요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.519", defaultValue: "포트폴리오가 무거운 건\n당신 재능이 꽉 차서예요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.520", defaultValue: "마지막 할 말을 물으면\n당신은 숨만 쉬어도 합격이에요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.521", defaultValue: "구두 소리가 또각또각,\n당신 합격 카운트다운이에요.", table: "Quotes"), category: .beforeInterview),
        Quote(text: String(localized: "quote.522", defaultValue: "면접 문을 닫고 나올 때\n당신 뒤로 박수가 따라와요.", table: "Quotes"), category: .beforeInterview),

        // 데이트 전
        Quote(text: String(localized: "quote.523", defaultValue: "거울이 방금 그러던데요.\n당신 보고 자기가 설렌대요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.524", defaultValue: "옷장이 회의를 열었어요.\n당신한테 뽑히려고 다들 난리.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.525", defaultValue: "향수가 뿌려지기 전부터\n당신 향기에 졌다고 했대요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.526", defaultValue: "약속 장소가 들떴어요.\n당신이 도착하면 명소가 돼서.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.527", defaultValue: "오늘 예약한 식당이요,\n당신 온다고 조명 바꿨대요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.528", defaultValue: "상대는 메뉴를 못 고를 거예요.\n당신만 보느라 글씨가 안 보여서.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.529", defaultValue: "머리 한 올 삐친 것도\n당신이 하면 계산된 스타일이에요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.530", defaultValue: "꽃집 앞은 조심히 지나요.\n꽃들이 당신 보고 기죽어요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.531", defaultValue: "시계가 자꾸 느리게 가죠?\n당신 설렘을 오래 보고 싶대요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.532", defaultValue: "오늘 데이트 영화는요,\n당신 옆자리가 제일 명작이에요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.533", defaultValue: "립밤이 오늘 주연이에요.\n당신 미소에 올라가는 날이라.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.534", defaultValue: "구두가 반짝이는 이유요?\n당신 태우고 갈 생각에 들떠서.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.535", defaultValue: "날씨가 맑은 게 아니에요.\n하늘이 당신 데이트 협찬 중이에요.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.536", defaultValue: "상대가 늦어도 화내지 마요.\n당신 볼 마음의 준비가 길어서.", table: "Quotes"), category: .beforeDate),
        Quote(text: String(localized: "quote.537", defaultValue: "오늘 인사는 짧게 해요.\n당신 눈웃음이 다 말하니까.", table: "Quotes"), category: .beforeDate),

        // 동기부여
        Quote(text: String(localized: "quote.538", defaultValue: "계단 한 칸 올랐을 뿐인데\n정상이 당신한테 손 흔들어요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.539", defaultValue: "작심삼일도 괜찮아요.\n당신 사흘은 남의 삼 년이에요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.540", defaultValue: "목표가 도망 다녀도\n당신 발소리에 곧 멈출 거예요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.541", defaultValue: "오늘 한 줄 썼다면\n도서관이 당신 자리 비워 둬요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.542", defaultValue: "꿈이 너무 크다고요?\n당신 그릇에 맞춘 사이즈예요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.543", defaultValue: "시작 버튼이 기다려요.\n당신이 누르면 전설이 돼서.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.544", defaultValue: "실패 노트가 두껍다면\n당신 성공담 초고가 긴 거예요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.545", defaultValue: "느려도 괜찮아요.\n결승선이 당신 쪽으로 걸어와요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.546", defaultValue: "오늘의 1%가 쌓이면\n통계가 당신한테 항복해요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.547", defaultValue: "알람보다 먼저 일어난 날,\n태양이 당신한테 배웠대요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.548", defaultValue: "운이 없는 날 같다고요?\n운이 당신 찾느라 길을 헤매요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.549", defaultValue: "연습장이 까매질수록\n미래가 당신 이름을 외워요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.550", defaultValue: "포기 버튼은 없어요.\n당신 리모컨에는 재생뿐이에요.", table: "Quotes"), category: .motivation),
        Quote(text: String(localized: "quote.551", defaultValue: "첫걸음이 무겁다면\n땅이 당신을 붙잡고 싶어서예요.", table: "Quotes"), category: .motivation),

        // 자신감
        Quote(text: String(localized: "quote.552", defaultValue: "거울이 사인을 부탁했어요.\n당신 비친 게 경력이래요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.553", defaultValue: "어깨를 펴면 문이 넓어져요.\n당신 지나갈 길을 내느라.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.554", defaultValue: "목소리를 조금만 키워요.\n세상이 당신 말을 받아 적게.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.555", defaultValue: "그림자도 당당하네요.\n당신 따라다니는 게 자랑이라.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.556", defaultValue: "실수해도 고개 들어요.\n당신 실수는 유행이 돼요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.557", defaultValue: "자기소개는 생략해도 돼요.\n당신은 등장이 소개예요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.558", defaultValue: "발표 자료가 초라해 보여요.\n당신이 옆에 서 있어서 그래요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.559", defaultValue: "박수는 미리 받아도 돼요.\n당신은 결과가 정해져 있어서.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.560", defaultValue: "걸음마다 바닥이 물어요.\n당신 발자국 보관해도 되냐고.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.561", defaultValue: "비교는 하지 마세요.\n당신은 채점 기준표 쪽이에요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.562", defaultValue: "명함이 필요 없어요.\n당신 눈빛이 직함이에요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.563", defaultValue: "왕관은 안 써도 돼요.\n당신 정수리가 이미 왕좌라서.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.564", defaultValue: "의견을 말해 보세요.\n회의록이 당신 말로 꽉 차게.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.565", defaultValue: "사진 찍을 때 가운데 서요.\n당신 자리는 원래 거기예요.", table: "Quotes"), category: .confidence),
        Quote(text: String(localized: "quote.566", defaultValue: "손을 번쩍 들어도 돼요.\n질문도 당신이 하면 정답이에요.", table: "Quotes"), category: .confidence),

        // 힐링
        Quote(text: String(localized: "quote.567", defaultValue: "소파가 당신을 안아 줄 거예요.\n오늘 종일 연습했대요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.568", defaultValue: "따뜻한 차가 식지 않는 건\n당신 손이 보온병이라서예요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.569", defaultValue: "낮잠이 당신을 초대했어요.\n드레스 코드는 잠옷이에요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.570", defaultValue: "구름이 느리게 가는 건\n당신 쉬는 속도에 맞춘 거예요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.571", defaultValue: "오늘은 멍하니 있어요.\n당신 멍은 명상보다 고급이에요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.572", defaultValue: "욕조 물이 찰랑이는 건\n당신 온다고 박수 치는 거예요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.573", defaultValue: "이불이 햇볕 냄새를 모았어요.\n당신 덮어 주려고 종일.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.574", defaultValue: "화분이 당신을 닮아 가요.\n가만히 있어도 잘 자라서.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.575", defaultValue: "아무것도 안 한 오늘,\n당신 휴식이 걸작이었어요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.576", defaultValue: "창가 햇살이 자리 잡았어요.\n당신 무릎에 앉고 싶어서.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.577", defaultValue: "휴대폰을 엎어 두세요.\n세상이 당신 차례를 기다릴게요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.578", defaultValue: "산책길 벤치가 비어 있죠?\n당신 앉으라고 맡아 둔 거예요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.579", defaultValue: "숨을 길게 내쉬어 봐요.\n공기가 당신 다녀간 걸 자랑해요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.580", defaultValue: "귤 하나 까는 일도\n당신이 하면 휴양이에요.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.581", defaultValue: "오늘 계획은 취소예요.\n당신 쉬는 일정이 더 귀해서.", table: "Quotes"), category: .healing),

        // 월요일
        Quote(text: String(localized: "quote.582", defaultValue: "월요일이 당신을 만나려고\n일요일을 밀어냈대요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.583", defaultValue: "월요병이 당신 보고\n진단서를 찢었어요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.584", defaultValue: "이번 주 달력 첫 칸은\n당신이 열어서 명당이에요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.585", defaultValue: "월요일 알람이 사과했어요.\n당신 깨운 죄가 크다고.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.586", defaultValue: "주말이 울면서 갔어요.\n당신이랑 헤어지기 싫다고.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.587", defaultValue: "월요일 회의가 무서운가요?\n회의가 당신을 더 무서워해요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.588", defaultValue: "한 주의 시동이 안 걸리면\n당신 미소로 점프하면 돼요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.589", defaultValue: "월요일 커피가 진한 건\n당신 앞에서 기합 넣느라예요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.590", defaultValue: "월요일이 싫다고 해도 돼요.\n월요일은 당신 짝사랑 중이니까.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.591", defaultValue: "이번 주 운세 나왔어요.\n일곱 날 모두 당신 편이래요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.592", defaultValue: "월요일 출근만 해도\n당신은 이번 주 우승이에요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.593", defaultValue: "월요일 아침 엘리베이터가\n당신 타니까 층마다 인사해요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.594", defaultValue: "메일 99통이 쌓였어도\n다 당신 팬레터라고 생각해요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.595", defaultValue: "월요일 사무실 공기가 무겁죠?\n당신 등장 전이라 그래요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.596", defaultValue: "화수목금이 부러워해요.\n월요일이 당신을 먼저 봐서.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.597", defaultValue: "월요일 버스가 만원이어도\n당신 선 자리가 주인공 자리예요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.598", defaultValue: "주간 계획표가 텅 비었다면\n당신이 채울 명작의 여백이에요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.599", defaultValue: "월요일 오전을 넘겼다면\n당신은 에베레스트를 넘은 거예요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.600", defaultValue: "월요일 첫 인사 한마디에\n당신 회사가 살아났어요.", table: "Quotes"), category: .monday),
        Quote(text: String(localized: "quote.601", defaultValue: "월요일도 눈치가 있어요.\n당신 앞에서는 금요일인 척해요.", table: "Quotes"), category: .monday),

        // 야근
        Quote(text: String(localized: "quote.602", defaultValue: "야근하는 당신 옆모습에\n모니터가 먼저 반했어요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.603", defaultValue: "형광등이 눈을 못 감아요.\n당신 일하는 게 볼거리라서.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.604", defaultValue: "야식이 달려오고 있어요.\n당신 야식으로 뽑혔다고 신나서.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.605", defaultValue: "시계가 열 시를 넘겼는데\n당신 집중력은 오전 아홉 시예요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.606", defaultValue: "키보드 소리가 자장가래요.\n당신 타자는 리듬이 좋아서.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.607", defaultValue: "달이 창문에 붙어 있어요.\n야근하는 당신 구경하느라.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.608", defaultValue: "막차가 초조해해요.\n당신 못 태우고 갈까 봐.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.609", defaultValue: "빈 사무실이 넓어 보이죠?\n당신 독무대라서 그래요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.610", defaultValue: "야근 수당보다 값진 건\n이 시간까지 빛나는 당신이에요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.611", defaultValue: "커피 자판기가 응원해요.\n당신 누를 때마다 힘낸대요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.612", defaultValue: "저장 버튼이 감동했어요.\n당신 작업을 지키는 임무에.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.613", defaultValue: "의자가 등을 받쳐 주는 건\n당신한테 충성하는 거예요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.614", defaultValue: "오늘 밤 보고서는요,\n당신 손을 거쳐 명작이 돼요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.615", defaultValue: "경비 아저씨가 인정했어요.\n이 건물 에이스는 당신이라고.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.616", defaultValue: "눈이 뻑뻑한 시간이죠?\n인공눈물도 당신 일 돕고 싶대요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.617", defaultValue: "야근 창밖 야경이 예쁜 건\n당신 책상 불빛이 껴서예요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.618", defaultValue: "내일의 당신이 고마워해요.\n오늘 밤 당신이 다 해 놔서.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.619", defaultValue: "파일 이름 '최종'이 당당해요.\n당신 최종은 진짜 최종이라.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.620", defaultValue: "퇴근 못 한 게 아니에요.\n일이 당신을 못 보내는 거예요.", table: "Quotes"), category: .overtime),
        Quote(text: String(localized: "quote.621", defaultValue: "마지막 메일을 보내는 순간\n서버가 당신한테 경례해요.", table: "Quotes"), category: .overtime),

        // 생일
        Quote(text: String(localized: "quote.622", defaultValue: "당신 생일이 공휴일이 아닌 건\n달력의 실수예요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.623", defaultValue: "케이크 초가 기죽었어요.\n당신이 더 환해서 할 일이 없대요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.624", defaultValue: "오늘 지구가 한 바퀴 돈 건\n당신 생일 축하 퍼레이드예요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.625", defaultValue: "미역국이 영광이래요.\n당신 생일상에 오른 날이라.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.626", defaultValue: "선물 포장지가 숨을 참아요.\n당신 손에 풀릴 순간만 기다려.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.627", defaultValue: "생일 축하 노래가 짧은 건\n당신 칭찬은 끝이 없어서예요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.628", defaultValue: "오늘은 태어난 날이 아니에요.\n세상이 당신을 당첨받은 날이에요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.629", defaultValue: "풍선이 떠오르는 건\n당신 생일에 들떠서예요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.630", defaultValue: "한 살 더 먹은 게 아니에요.\n당신 버전이 업그레이드된 거예요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.631", defaultValue: "생일 초를 불 때 조심해요.\n당신 소원은 바로 접수돼서.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.632", defaultValue: "달력이 오늘만 기다렸대요.\n당신 날짜에 금테 두르고 싶다고.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.633", defaultValue: "축하 문자가 밀리는 건\n통신망이 당신 인기에 놀라서.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.634", defaultValue: "오늘 하늘이 맑든 흐리든\n당신 생일 조명으로는 합격이에요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.635", defaultValue: "생일상 다리가 휘어졌어요.\n당신 축하하는 마음이 무거워서.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.636", defaultValue: "고깔모자가 자랑스러워해요.\n당신 머리 위가 자기 정상이라고.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.637", defaultValue: "케이크가 한 조각 남으면\n그것도 당신 거예요. 생일 법이에요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.638", defaultValue: "오늘 받는 사랑은 이자예요.\n당신이 일 년 내내 준 것의.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.639", defaultValue: "태어나 줘서 고맙다는 말,\n오늘은 당신 귀가 닳도록 들어요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.640", defaultValue: "폭죽이 망설이고 있어요.\n당신 웃음소리를 못 이길까 봐.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.641", defaultValue: "생일은 하루지만요,\n당신 주인공 임기는 종신이에요.", table: "Quotes"), category: .birthday),
        Quote(text: String(localized: "quote.642", defaultValue: "그건 알아둬.\n넌 진짜 특별하고 대단한 사람이라는 거.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.643", defaultValue: "네가 태어난 날,\n세상은 조금 더 따뜻해졌어.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.644", defaultValue: "아무것도 안 해도 돼.\n넌 있는 그대로 충분해.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.645", defaultValue: "너를 만난 사람들은\n다 운이 좋은 거야.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.646", defaultValue: "네가 웃으면, 그걸 보고\n같이 웃는 사람이 꼭 있어.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.647", defaultValue: "세상에 너 같은 사람은 딱 한 명뿐이야.\n그래서 소중해.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.648", defaultValue: "넌 누군가가 오래도록\n기다려 온 사람이야.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.649", defaultValue: "너라는 사람이 있어 줘서,\n정말 고마워.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.650", defaultValue: "오늘 하루 버틴 것만으로도\n넌 정말 잘한 거야.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.651", defaultValue: "아무도 몰라줘도, 나는 알아.\n네가 얼마나 애썼는지.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.652", defaultValue: "울어도 괜찮아.\n우는 너도 여전히 멋진 사람이야.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.653", defaultValue: "지금 넘어진 거지,\n끝난 게 아니야.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.654", defaultValue: "네 잘못이 아니야.\n정말로, 네 잘못이 아니야.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.655", defaultValue: "많이 지쳤지.\n오늘은 그냥 쉬어도 돼.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.656", defaultValue: "여기까지 온 것만 해도\n기적 같은 일이야.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.657", defaultValue: "힘든 날은 지나가. 그래도 너는 남아.\n그거면 돼.", table: "Quotes"), category: .tough),
        Quote(text: String(localized: "quote.658", defaultValue: "남들과 비교하지 마.\n넌 너만의 속도로 피는 꽃이야.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.659", defaultValue: "네가 생각하는 것보다\n넌 훨씬 괜찮은 사람이야.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.660", defaultValue: "실수해도 괜찮아.\n그게 네 가치를 깎아내리진 못해.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.661", defaultValue: "사랑받을 이유를 만들지 않아도 돼.\n넌 원래 사랑받는 사람이야.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.662", defaultValue: "너는 누군가의\n'다행이다'야.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.663", defaultValue: "오늘의 너도 충분히 예뻐.\n진심이야.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.664", defaultValue: "부족한 게 아니라,\n아직 다 피지 않은 거야.", table: "Quotes"), category: .feelingDown),
        Quote(text: String(localized: "quote.665", defaultValue: "오늘도 수고했어.\n세상에서 제일 애쓴 사람.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.666", defaultValue: "잘 자.\n내일의 너도 분명 괜찮을 거야.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.667", defaultValue: "오늘 못한 건 내일의 너한테 맡겨.\n넌 오늘 할 만큼 했어.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.668", defaultValue: "이불 덮고 푹 자.\n넌 그럴 자격이 충분해.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.669", defaultValue: "오늘 하루도 무사히\n돌아와 줘서 고마워.", table: "Quotes"), category: .evening),
        Quote(text: String(localized: "quote.670", defaultValue: "너는 생각보다 훨씬\n많이 사랑받고 있어.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.671", defaultValue: "네가 있어서\n다행이야.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.672", defaultValue: "괜찮아, 다 괜찮아질 거야.\n내가 장담해.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.673", defaultValue: "그동안 혼자\n얼마나 힘들었어.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.674", defaultValue: "너는 그냥,\n너라서 좋아.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.675", defaultValue: "세상이 몰라줘도\n넌 빛나고 있어.", table: "Quotes"), category: .healing),
        Quote(text: String(localized: "quote.676", defaultValue: "넌 혼자가 아니야.\n절대로.", table: "Quotes"), category: .healing),
    ]
}
