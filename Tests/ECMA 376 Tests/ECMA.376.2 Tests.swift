import ECMA_376
import Testing

@Suite
struct `ECMA.376.2 Tests` {
    @Test
    func `old and new paths of part 2 are the same types`() {
        #expect(ECMA.`376`.Package.self == ECMA.`376`.`2`.Package.self)
        #expect(ECMA.`376`.Package.Error.self == ECMA.`376`.`2`.Package.Error.self)
        #expect(ECMA.`376`.Part.Name.self == ECMA.`376`.`2`.Part.Name.self)
        #expect(ECMA.`376`.Relationship.self == ECMA.`376`.`2`.Relationship.self)
        #expect(ECMA.`376`.Relationship.Kind.self == ECMA.`376`.`2`.Relationship.Kind.self)
        #expect(ECMA.`376`.Relationship.Mode.self == ECMA.`376`.`2`.Relationship.Mode.self)
    }
}
