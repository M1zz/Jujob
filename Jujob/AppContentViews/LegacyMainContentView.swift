//
//  LegacyMainContentView.swift
//  Jujob
//
//  ⚠️ 새 디자인을 모두에게 내는 배포에서 이 파일을 지운다.
//
//  지금 홈 (새 디자인을 켜지 않았을 때): 위에 제목과 위젯 미리보기, 아래 어두운 판에 내 주접 관리 · 상세 설정 · Pro · 문의.
//  시트는 `MainContentView` 가 띄운다 — 여기서는 무엇을 띄울지만 정한다.
//

import SwiftUI
import LeeoKit

struct LegacyMainContentView: View {
    @ObservedObject var manager: WidgetManager
    @Binding var actionSheet: PresentationType?
    @ObservedObject private var pro = JujobPro.shared
    // 아이폰 듀오: 펴면 왼쪽(세로면 아래) 꾸미기 | 오른쪽(위) 위젯 미리보기 (LeeoKit Fold)
    @Environment(\.foldLayout) private var fold

    var body: some View {
        // 접혀 있거나 보통 아이폰이면 고르는 쪽만 그린다.
        FoldSplitView {
            mainScreen
        } result: {
            foldPreviewPane
        }
        .onAppear {
            primaryColor = manager.gradientColors.first!
            secondaryColor = manager.gradientColors.last!
            textAlignmentIndex = manager.contentAlignment.indexValue
            refreshIntervalIndex = manager.refreshInterval.indexValue
        }
    }

    /// 접힌 화면 그대로의 본 화면. 펴면 제목 · 미리보기는 결과 쪽 판으로 가고 꾸미기 도구만 남는다.
    /// 꾸미기 도구는 늘 같은 자리에 있어서 펴고 접어도 스크롤한 자리가 이어진다.
    private var mainScreen: some View {
        ZStack {
            //            Color(#colorLiteral(red: 0.9490196078, green: 0.9490196078, blue: 0.968627451, alpha: 1)).edgesIgnoringSafeArea(.all)
            if !fold.isUnfolded {
                TutorialButton
            }
            VStack(alignment: .center, spacing: 0) {
                if !fold.isUnfolded {
                    HeaderView
                        .padding(.horizontal)
                        .padding(.top)

                    Spacer()

                    // 프리뷰를 가운데 배치
                    WidgetSizePreview(manager: manager)
                        .frame(height: windowHeight * 0.3)

                    Spacer()
                }

                EditingToolsView
            }
        }
    }

    /// 창 높이. 보통 아이폰은 화면 높이와 같고, 듀오 바깥 화면처럼 화면(`UIScreen.main`)과 창이 다르면 창을 따른다.
    private var windowHeight: CGFloat {
        fold.windowSize.height > 0 ? fold.windowSize.height : UIScreen.main.bounds.height
    }

    /// 펼친 화면의 결과 쪽: 제목과 위젯 미리보기. 미리보기는 화면이 아니라 이 판 크기로 잰다.
    private var foldPreviewPane: some View {
        ZStack {
            TutorialButton
            VStack(alignment: .center, spacing: 0) {
                HeaderView
                    .padding(.horizontal)
                    .padding(.top)
                GeometryReader { proxy in
                    WidgetSizePreview(manager: manager, fitting: proxy.size)
                        .frame(maxHeight: .infinity)
                }
            }
        }
    }

    /// Tutorial button
    private var TutorialButton: some View {
        VStack {
            HStack {
                Spacer()
                // 설정 — 앞으로 만들 기능(새 디자인 미리 써 보기)이 여기 있다
                Button(action: {
                    actionSheet = .settings
                }, label: {
                    Image(systemName: "gearshape")
                        .font(.system(size: 22))
                        .foregroundColor(.gray)
                })
                .accessibilityLabel(Text("설정"))
                .padding(.trailing, 12)
                Button(action: {
                    actionSheet = .tutorial
                }, label: {
                    Image(systemName: "info.circle")
                        .font(.system(size: 22))
                        .foregroundColor(.gray)
                })
                .accessibilityLabel(Text("Tutorial"))
            }
            .padding()
            Spacer()
        }
    }
    
    /// Main header text view
    private var HeaderView: some View {
        Text("오늘의 주접")
            .font(.largeTitle).bold()
            .accessibilityAddTraits(.isHeader)
            .multilineTextAlignment(.center)
            // 오른쪽 위 단추 둘(설정 · 안내)과 겹치지 않게 양옆을 비우고, 긴 언어는 한 줄로 줄인다
            .lineLimit(1)
            .minimumScaleFactor(0.4)
            .padding(.horizontal, 80)
    }
    
    /// Editing tools container view
    private var EditingToolsView: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                Spacer(minLength: 30)
                NewFeatures
                Spacer(minLength: 40)
                DetailedSettings
                Spacer(minLength: 40)
                ProSection
                Spacer(minLength: 40)
                DeveloperContact
                Spacer(minLength: 50)
            }
        }
        .padding([.leading, .trailing], 30)
        .foregroundColor(.white)
        .background(RoundedCorner(radius: 35, corners: [.topLeft, .topRight]).foregroundColor(Color(#colorLiteral(red: 0.1350388601, green: 0.1350388601, blue: 0.1350388601, alpha: 1))))
        .edgesIgnoringSafeArea(.bottom)
        // 이 판은 늘 어둡다. 함께 쓰는 줄(Pro · 응원하기 · 백업)의 색이 어두운 쪽으로 풀리게 한다.
        .environment(\.colorScheme, .dark)
    }

    // MARK: - New Features Section
    private var NewFeatures: some View {
        VStack {
            // 헤더 + 카테고리 배지
            HStack {
                Text(String(localized: "내 주접 관리").uppercased())
                    .font(.system(.subheadline))
                    .fontWeight(.bold)
                    .padding(.leading, 15)
                    .foregroundColor(Color(#colorLiteral(red: 0.9488552213, green: 0.9487094283, blue: 0.9693081975, alpha: 1)))
                    .accessibilityAddTraits(.isHeader)

                Spacer()

                // 카테고리 배지
                HStack(spacing: 6) {
                    Text(manager.currentQuoteCategory.emoji)
                        .font(.system(.subheadline))
                        .accessibilityHidden(true)
                    Text(manager.currentQuoteCategory.displayName)
                        .font(.system(.caption, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color.white.opacity(0.15))
                )
                .overlay(
                    Capsule()
                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                )
                .padding(.trailing, 15)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                LegacyFeatureButton(
                    icon: "face.smiling",
                    title: String(localized: "기분 선택"),
                    color: .blue
                ) {
                    actionSheet = .moodSelection
                }

                LegacyFeatureButton(
                    icon: "star.fill",
                    title: String(localized: "즐겨찾기"),
                    color: .yellow
                ) {
                    actionSheet = .saved(.favorites)
                }

                LegacyFeatureButton(
                    icon: "clock.fill",
                    title: String(localized: "히스토리"),
                    color: .green
                ) {
                    actionSheet = .saved(.history)
                }

                LegacyFeatureButton(
                    icon: "trophy.fill",
                    title: String(localized: "나의 기록"),
                    color: .orange
                ) {
                    actionSheet = .achievements
                }

                LegacyFeatureButton(
                    icon: "person.circle",
                    title: String(localized: "이름 설정"),
                    color: .purple
                ) {
                    actionSheet = .userNameSetting
                }

                LegacyFeatureButton(
                    icon: "arrow.right.circle.fill",
                    title: String(localized: "다음 주접"),
                    color: .cyan
                ) {
                    manager.loadNextQuote()
                }
            }
            .padding()
            .background(RoundedRectangle(cornerRadius: 15).foregroundColor(Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))))
        }
    }

    // MARK: - Detailed Settings Section
    private var DetailedSettings: some View {
        VStack(spacing: 30) {
            createSectionHeader(title: String(localized: "상세 설정"))

            BackgroundGradient
            FontStyle
            QuoteSettings
        }
    }

    // MARK: - Background Gradient and Image
    @State private var primaryColor: Color = Color(#colorLiteral(red: 0.9529411793, green: 0.6862745285, blue: 0.1333333403, alpha: 1))
    @State private var secondaryColor: Color = Color(#colorLiteral(red: 0.9529411793, green: 0.5576358299, blue: 0.1333333403, alpha: 1))
    private var BackgroundGradient: some View {
        VStack {
            HStack {
                Text("배경 설정")
                    .font(.system(.callout, weight: .semibold))
                    .foregroundColor(.white)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
            }
            .padding(.bottom, 10)

            VStack(spacing: 20) {
                if pro.isOpen {
                    HStack(spacing: 20) {
                        ColorPicker("그라데이션 색", selection: $primaryColor).onChange(of: primaryColor) {  _, newValue in
                            manager.selectedBackgroundColor = [newValue, secondaryColor]
                        }
                        ColorPicker("그라데이션 끝 색", selection: $secondaryColor).labelsHidden().onChange(of: secondaryColor) { _, newValue in
                            manager.selectedBackgroundColor = [primaryColor, newValue]
                        }
                    }
                } else {
                    LockedRow(title: "그라데이션 색") { pro.present(.colors) }
                }
                Divider().background(Color.white)
                HStack {
                    Text("배경이미지")
                    Spacer()
                    
                    Button(action: {
                        manager.backgroundImageName = ""
                    }, label: {
                        Image(systemName: "trash.circle").resizable().aspectRatio(contentMode: .fit)
                    })
                    .frame(width: 25, height: 25)
                    .accessibilityLabel(Text("배경이미지 삭제"))
                    .padding(.trailing, 15)
                    
                    if !pro.isOpen {
                        ProBadge().padding(.trailing, 10)
                    }

                    Button(action: {
                        if pro.isOpen {
                            actionSheet = .photoPicker
                        } else {
                            pro.present(.backgroundImage)
                        }
                    }, label: {
                        VStack {
                            if let image = UIImage(named: manager.displayBackgroundImageName) {
                                Image(uiImage: image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .cornerRadius(10)
                            } else {
                                Image(systemName: "photo")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            }
                        }
                        .frame(width: 45, height: 30)
                        .contentShape(Rectangle()).clipped()
                    })
                    .accessibilityLabel(Text("배경이미지"))
                }
            }
            .padding()
            .background(RoundedRectangle(cornerRadius: 15).foregroundColor(Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))))
        }
    }

    // MARK: - Font Style, Text Color and Text Alignment
    @State private var textAlignmentIndex: Int = 1
    private var FontStyle: some View {
        VStack {
            HStack {
                Text("폰트 설정")
                    .font(.system(.callout, weight: .semibold))
                    .foregroundColor(.white)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
            }
            .padding(.bottom, 10)

            VStack(spacing: 20) {
                HStack {
                    Text("폰트")
                    Spacer()
                    Button(action: {
                        actionSheet = .fontPicker
                    }, label: {
                        Text(manager.displayFont).bold()
                    })
                }
                Divider().background(Color.white)
                if pro.isOpen {
                    HStack {
                        Text("행간")
                        Spacer()
                            .frame(width: 70)
                        Slider(value: $manager.selectedTextLineSpacing, in: 0...40)
                            .accessibilityLabel(Text("행간"))
                            .accessibilityValue(Text(verbatim: "\(Int(manager.selectedTextLineSpacing))"))
                    }
                } else {
                    LockedRow(title: "행간") { pro.present(.lineSpacing) }
                }
                Divider().background(Color.white)
                if pro.isOpen {
                    ColorPicker("글자 색", selection: $manager.selectedTextColor)
                } else {
                    LockedRow(title: "글자 색") { pro.present(.colors) }
                }
                Divider().background(Color.white)
                LegacyTextAlignmentPicker(selection: $textAlignmentIndex, manager: manager)
            }
            .padding()
            .background(RoundedRectangle(cornerRadius: 15).foregroundColor(Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))))
        }
    }

    // MARK: - Show Author, Change quote category and other settings
    @State private var refreshIntervalIndex: Int = 0
    private var QuoteSettings: some View {
        VStack {
            HStack {
                Text("위젯 설정")
                    .font(.system(.callout, weight: .semibold))
                    .foregroundColor(.white)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
            }
            .padding(.bottom, 10)

            VStack(spacing: 20) {
                //                HStack {
                //                    Text("카테고리")
                //                    Spacer()
                //                    Button(action: {
                //                        actionSheet = .categoryPicker
                //                    }, label: {
                //                        Text(manager.currentQuoteCategory.rawValue.capitalized).bold()
                //                    })
                //                }
                //                Divider().background(Color.white)
                Toggle("제안한 사람", isOn: $manager.showQuoteAuthor)
                Divider().background(Color.white)
                VStack {
                    HStack {
                        Text("새로고침 주기")
                        Spacer()
                    }
                    Picker("", selection: $refreshIntervalIndex, content: {
                        ForEach(0..<RefreshInterval.allCases.count, content: { index in
                            Text(RefreshInterval.allCases[index].displayName)
                        })
                    })
                    .onChange(of: refreshIntervalIndex) { _, newValue in
                        manager.refreshInterval = RefreshInterval.allCases[newValue]
                    }
                    .background(RoundedRectangle(cornerRadius: 8).foregroundColor(Color(#colorLiteral(red: 0.6965066386, green: 0.6965066386, blue: 0.6965066386, alpha: 1))))
                    .pickerStyle(SegmentedPickerStyle())
                    .labelsHidden()
                    .accessibilityLabel(Text("새로고침 주기"))
                }
            }
            .padding()
            .background(RoundedRectangle(cornerRadius: 15).foregroundColor(Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))))
        }
    }

    // MARK: - 오늘의 주접 Pro
    private var ProSection: some View {
        VStack {
            createSectionHeader(title: String(localized: "오늘의 주접 Pro"))
                .padding(.bottom, 10)
            ProSettingsSection { actionSheet = .graduation }
                .padding()
                .background(RoundedRectangle(cornerRadius: 15).foregroundColor(Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))))
        }
    }

    // MARK: - 개발자 문의
    private var DeveloperContact: some View {
        VStack {
            createSectionHeader(title: String(localized: "개발자에게 문의"))
                .padding(.bottom, 10)

            VStack(spacing: 20) {
                Link(destination: URL(string: "mailto:leeo@kakao.com")!) {
                    HStack {
                        Image(systemName: "envelope")
                            .font(.system(size: 18))
                            .foregroundColor(.blue)
                            .frame(width: 28)
                        Text("이메일로 문의하기")
                            .foregroundColor(.white)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.gray)
                            .accessibilityHidden(true)
                    }
                }
                Divider().background(Color.white)
                Link(destination: URL(string: "https://instagram.com/lee25_ios")!) {
                    HStack {
                        Image(systemName: "paperplane")
                            .font(.system(size: 18))
                            .foregroundColor(.pink)
                            .frame(width: 28)
                        Text("인스타그램 DM (@lee25_ios)")
                            .foregroundColor(.white)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.gray)
                    }
                }
                // 개발자 응원하기 — 판매 중인 팁이 있어야 선다
                JujobTipJarRow()
                // 백업 및 복원 — 매일 · 업데이트 직전 떠 둔 백업에서 되살린다
                JujobVaultRow()
            }
            .padding()
            .background(RoundedRectangle(cornerRadius: 15).foregroundColor(Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1))))
        }
    }
}

// MARK: - Helper functions
extension LegacyMainContentView {
    private func createSectionHeader(title: String) -> some View {
        HStack {
            Text(title.uppercased()).font(.system(.subheadline)).fontWeight(.bold).padding(.leading, 15)
                .accessibilityAddTraits(.isHeader)
            Spacer()
        }
        .foregroundColor(Color(#colorLiteral(red: 0.9488552213, green: 0.9487094283, blue: 0.9693081975, alpha: 1)))
    }
}

// MARK: - Feature Button Component
struct LegacyFeatureButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(color)
                    .accessibilityHidden(true)

                Text(title)
                    .font(.system(.footnote, weight: .medium))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 80)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(#colorLiteral(red: 0.1764705926, green: 0.1921568662, blue: 0.2078431398, alpha: 1)))
            )
        }
    }
}

// MARK: - Text Alignment Picker Component
struct LegacyTextAlignmentPicker: View {
    @Binding var selection: Int
    @ObservedObject var manager: WidgetManager

    private let bgColor = Color(#colorLiteral(red: 0.6965066386, green: 0.6965066386, blue: 0.6965066386, alpha: 1))

    var body: some View {
        VStack {
            Picker("", selection: $selection) {
                Text("왼쪽").tag(0)
                Text("중앙").tag(1)
                Text("오른쪽").tag(2)
            }
            .pickerStyle(SegmentedPickerStyle())
            .labelsHidden()
            .accessibilityLabel(Text("텍스트 정렬"))
            .background(RoundedRectangle(cornerRadius: 8).foregroundColor(bgColor))
            .onChange(of: selection) { _, value in
                manager.contentAlignment = value == 0 ? .leading : value == 1 ? .center : .trailing
            }
        }
    }
}
