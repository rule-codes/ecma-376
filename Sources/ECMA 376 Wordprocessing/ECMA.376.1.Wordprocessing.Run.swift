public import ECMA_376

extension ECMA.`376`.`1`.Wordprocessing {
    public struct Run: Sendable, Hashable {
        public var content: [ECMA.`376`.`1`.Wordprocessing.Run.Content]

        public init(content: [ECMA.`376`.`1`.Wordprocessing.Run.Content]) {
            self.content = content
        }
    }
}

extension ECMA.`376`.`1`.Wordprocessing.Run {
    public var text: String {
        var text = ""
        for content in content {
            text += content.text
        }
        return text
    }

    public var textboxes: [[ECMA.`376`.`1`.Wordprocessing.Block]] {
        content.compactMap(\.textbox)
    }
}
