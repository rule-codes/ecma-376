public import ECMA_376

extension ECMA.`376`.`1`.Wordprocessing {
    public struct Footer: Sendable, Hashable {
        public var blocks: [ECMA.`376`.`1`.Wordprocessing.Block]

        public init(blocks: [ECMA.`376`.`1`.Wordprocessing.Block]) {
            self.blocks = blocks
        }
    }
}
