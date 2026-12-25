import AppIntents

/// 단축어용: 헤드폰을 이 기기로 연결만 한다. ANC 모드는 바꾸지 않는다.
struct ConnectHeadphoneIntent: AudioPlaybackIntent {   // 앱 프로세스에서 실행 (SetANCModeIntent 주석 참고)
    static var title: LocalizedStringResource = "이 기기에 헤드폰 연결"
    static var description = IntentDescription("다른 기기에 연결된 Px8 S2를 이 기기로 가져옵니다. 이미 연결돼 있으면 아무것도 바꾸지 않습니다.")
    static var openAppWhenRun = false

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        let message: String
        switch try await PX8Controller.shared.connectHeadphone() {
        case .already:   message = "이미 연결돼 있어요"
        case .connected: message = "헤드폰을 연결했어요"
        case .requested: message = "헤드폰에 연결을 요청했어요"
        }
        return .result(dialog: IntentDialog(stringLiteral: message))
    }
}
