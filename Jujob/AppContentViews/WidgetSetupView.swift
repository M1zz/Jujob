//
//  WidgetSetupView.swift
//  Jujob
//
//  위젯 꾸미기: 위젯 미리보기와 배경 · 글꼴 · 색 · 정렬 · 새로고침 주기, 그 아래 오늘의 주접 Pro.
//  위젯이 그려지는 모양(`WidgetView`)과 꾸미는 값(`WidgetManager`)은 그대로다. 이 화면은 그 값을 고르는 자리일 뿐이다.
//

import SwiftUI
import LeeoKit

struct WidgetSetupView: View {
    /// 이 화면 위에 띄우는 것
    private enum Sub: Identifiable, Hashable {
        case photoPicker, fontPicker, graduation
        case paywall(ProMoment)
        var id: Int { hashValue }
    }

    @ObservedObject var manager: WidgetManager
    @ObservedObject private var pro = JujobPro.shared
    @State private var sub: Sub?
    @State private var primaryColor: Color = WidgetManager.defaultBackgroundColors[0]
    @State private var secondaryColor: Color = WidgetManager.defaultBackgroundColors[1]
    @State private var textAlignmentIndex: Int = 1
    @State private var refreshIntervalIndex: Int = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                GeometryReader { proxy in
                    WidgetSizePreview(manager: manager, fitting: proxy.size)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .frame(height: 210)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        BackgroundGradient
                        FontStyle
                        QuoteSettings
                        ProSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                }
            }
            .jujobScreen()
            // 피사계 심도: 글꼴 · 사진 · 요금제 시트가 뜬 동안 꾸미던 화면이 물러난다 (LeeoCamera).
            .leeoDepth(sub != nil)
            .tint(JujobTheme.ink)
            .navigationTitle("위젯 꾸미기")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { CloseToolbarButton() }
        }
        .sheet(item: $sub) { item in
            switch item {
            case .photoPicker:
                LocalPhotoGallery(manager: manager)
            case .fontPicker:
                FontsListView(manager: manager)
            case .paywall(let moment):
                ProPaywallView(moment: moment)
            case .graduation:
                ProGraduationSheet().onAppear { pro.markGraduationOffered() }
            }
        }
        // 이 화면이 떠 있는 동안의 페이월은 여기 위에 띄운다. 글꼴 목록에서 불러도 그 시트를 페이월로 바꿔 띄운다.
        .onReceive(pro.paywallRequests) { sub = .paywall($0) }
        .onAppear {
            primaryColor = manager.gradientColors.first!
            secondaryColor = manager.gradientColors.last!
            textAlignmentIndex = manager.contentAlignment.indexValue
            refreshIntervalIndex = manager.refreshInterval.indexValue
        }
    }

    private func section<Content: View>(_ title: LocalizedStringKey, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.callout.weight(.bold))
                .accessibilityAddTraits(.isHeader)
            VStack(spacing: 18) { content() }
                .padding()
                .jujobCard()
        }
    }

    // MARK: - Background Gradient and Image
    private var BackgroundGradient: some View {
        section("배경 설정") {
            if pro.isOpen {
                HStack(spacing: 20) {
                    ColorPicker("그라데이션 색", selection: $primaryColor).onChange(of: primaryColor) { _, newValue in
                        manager.selectedBackgroundColor = [newValue, secondaryColor]
                    }
                    ColorPicker("그라데이션 끝 색", selection: $secondaryColor).labelsHidden().onChange(of: secondaryColor) { _, newValue in
                        manager.selectedBackgroundColor = [primaryColor, newValue]
                    }
                }
            } else {
                LockedRow(title: "그라데이션 색") { pro.present(.colors) }
            }
            Divider()
            HStack {
                Text("배경이미지")
                Spacer()

                Button(action: {
                    manager.backgroundImageName = ""
                }, label: {
                    Image(systemName: "trash.circle").resizable().aspectRatio(contentMode: .fit)
                        .frame(width: 25, height: 25)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                })
                .accessibilityLabel(Text("배경이미지 삭제"))

                if !pro.isOpen {
                    ProBadge().padding(.trailing, 10)
                }

                Button(action: {
                    if pro.isOpen {
                        sub = .photoPicker
                    } else {
                        pro.present(.backgroundImage)
                    }
                }, label: {
                    VStack {
                        if let image = UIImage(named: manager.displayBackgroundImageName) {
                            Image(uiImage: image)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 45, height: 30)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        } else {
                            Image(systemName: "photo")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 45, height: 30)
                        }
                    }
                    .frame(minWidth: 45, minHeight: 44)
                    .contentShape(Rectangle())
                })
                .accessibilityLabel(Text("배경이미지"))
            }
        }
    }

    // MARK: - Font Style, Text Color and Text Alignment
    private var FontStyle: some View {
        section("폰트 설정") {
            HStack {
                Text("폰트")
                Spacer()
                Button(action: {
                    sub = .fontPicker
                }, label: {
                    Text(manager.displayFont).bold().underline()
                        .frame(minHeight: 44)
                        .contentShape(Rectangle())
                })
            }
            Divider()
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
            Divider()
            if pro.isOpen {
                ColorPicker("글자 색", selection: $manager.selectedTextColor)
            } else {
                LockedRow(title: "글자 색") { pro.present(.colors) }
            }
            Divider()
            Picker("텍스트 정렬", selection: $textAlignmentIndex) {
                Text("왼쪽").tag(0)
                Text("중앙").tag(1)
                Text("오른쪽").tag(2)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .accessibilityLabel(Text("텍스트 정렬"))
            .onChange(of: textAlignmentIndex) { _, value in
                manager.contentAlignment = value == 0 ? .leading : value == 1 ? .center : .trailing
            }
        }
    }

    // MARK: - Show Author and refresh interval
    private var QuoteSettings: some View {
        section("위젯 설정") {
            Toggle("제안한 사람", isOn: $manager.showQuoteAuthor)
                .tint(JujobTheme.primary)
            Divider()
            VStack(alignment: .leading) {
                Text("새로고침 주기")
                Picker("새로고침 주기", selection: $refreshIntervalIndex) {
                    ForEach(0..<RefreshInterval.allCases.count, id: \.self) { index in
                        Text(RefreshInterval.allCases[index].displayName)
                    }
                }
                .onChange(of: refreshIntervalIndex) { _, newValue in
                    manager.refreshInterval = RefreshInterval.allCases[newValue]
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                .accessibilityLabel(Text("새로고침 주기"))
            }
        }
    }

    // MARK: - 오늘의 주접 Pro
    private var ProSection: some View {
        section("오늘의 주접 Pro") {
            ProSettingsSection { sub = .graduation }
        }
    }
}

// MARK: - 잠긴 꾸밈 줄
/// Pro 에서 열리는 꾸밈(색 · 행간)의 자리. 누르면 페이월이 뜬다.
struct LockedRow: View {
    let title: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                Spacer()
                ProBadge()
            }
            .frame(minHeight: 44)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(title))
        .accessibilityValue(Text("Pro에서 열려요"))
        .accessibilityAddTraits(.isButton)
    }
}

struct WidgetSetupView_Previews: PreviewProvider {
    static var previews: some View {
        WidgetSetupView(manager: WidgetManager())
    }
}
