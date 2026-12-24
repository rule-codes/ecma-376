public import ECMA_376

extension ECMA.`376`.`1`.Wordprocessing {
    public struct Paragraph: Sendable, Hashable {
        public var runs: [ECMA.`376`.`1`.Wordprocessing.Run]

        public init(runs: [ECMA.`376`.`1`.Wordprocessing.Run]) {
            self.runs = runs
        }
    }
}

extension ECMA.`376`.`1`.Wordprocessing.Paragraph {
    public var text: String {
        var text = ""
        for run in runs {
            for content in run.content {
                text += content.text
            }
        }
        return text
    }

    public var textboxes: [[ECMA.`376`.`1`.Wordprocessing.Block]] {
        runs.flatMap(\.textboxes)
    }
}
