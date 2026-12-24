import ECMA_376
import ECMA_376_Spreadsheet
import Testing

@Suite
struct `ECMA.376.1.Spreadsheet Tests` {
    @Test
    func `old and new paths of part 1 are the same types`() {
        #expect(ECMA.`376`.Spreadsheet.Cell.self == ECMA.`376`.`1`.Spreadsheet.Cell.self)
        #expect(ECMA.`376`.Spreadsheet.Cell.Value.self == ECMA.`376`.`1`.Spreadsheet.Cell.Value.self)
        #expect(ECMA.`376`.Spreadsheet.Row.self == ECMA.`376`.`1`.Spreadsheet.Row.self)
        #expect(ECMA.`376`.Spreadsheet.Workbook.self == ECMA.`376`.`1`.Spreadsheet.Workbook.self)
        #expect(ECMA.`376`.Spreadsheet.Worksheet.self == ECMA.`376`.`1`.Spreadsheet.Worksheet.self)
    }
}
