import ECMA_376
import ECMA_376_Wordprocessing
import Testing

@Suite
struct `ECMA.376.1.Wordprocessing Tests` {
    @Test
    func `old and new paths of part 1 are the same types`() {
        #expect(ECMA.`376`.Wordprocessing.Block.self == ECMA.`376`.`1`.Wordprocessing.Block.self)
        #expect(ECMA.`376`.Wordprocessing.Document.self == ECMA.`376`.`1`.Wordprocessing.Document.self)
        #expect(ECMA.`376`.Wordprocessing.Footer.self == ECMA.`376`.`1`.Wordprocessing.Footer.self)
        #expect(ECMA.`376`.Wordprocessing.Header.self == ECMA.`376`.`1`.Wordprocessing.Header.self)
        #expect(ECMA.`376`.Wordprocessing.Paragraph.self == ECMA.`376`.`1`.Wordprocessing.Paragraph.self)
        #expect(ECMA.`376`.Wordprocessing.Run.self == ECMA.`376`.`1`.Wordprocessing.Run.self)
        #expect(ECMA.`376`.Wordprocessing.Run.Content.self == ECMA.`376`.`1`.Wordprocessing.Run.Content.self)
        #expect(ECMA.`376`.Wordprocessing.Table.self == ECMA.`376`.`1`.Wordprocessing.Table.self)
        #expect(ECMA.`376`.Wordprocessing.Table.Cell.self == ECMA.`376`.`1`.Wordprocessing.Table.Cell.self)
        #expect(ECMA.`376`.Wordprocessing.Table.Row.self == ECMA.`376`.`1`.Wordprocessing.Table.Row.self)
    }
}
