import ECMA_376
import Testing

@Suite
struct `ECMA.376 Tests` {
    @Test
    func `the standard's namespace is named by its number`() {
        #expect("\(ECMA.`376`.self)" == "`376`")
    }
}
