import ECMA_376
import W3C_XML

extension ECMA.`376`.`1`.Wordprocessing.Document {
    struct Source {
        let package: ECMA.`376`.`2`.Package
        let main: ECMA.`376`.`2`.Part.Name
        let body: W3C.XML.Element
        let relationships: [ECMA.`376`.`2`.Relationship]
    }
}

extension ECMA.`376`.`1`.Wordprocessing.Document.Source {
    func parts(
        referred element: String,
        root: String
    ) throws(ECMA.`376`.`2`.Package.Error) -> [[ECMA.`376`.`1`.Wordprocessing.Block]] {
        var names: [ECMA.`376`.`2`.Part.Name] = []
        let relationshipByID = Dictionary(relationships.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        for id in Self.references(element, in: body) {
            guard let relationship = relationshipByID[id] else { throw .unexpected(element) }
            let name = try main.resolve(relationship.target)
            if !names.contains(name) { names.append(name) }
        }
        return try names.map { name throws(ECMA.`376`.`2`.Package.Error) in
            let part = try package.markup(name)
            guard part.name.local == root else { throw .unexpected(part.name.qualified) }
            return ECMA.`376`.`1`.Wordprocessing.blocks(part)
        }
    }

    static func references(_ name: String, in element: W3C.XML.Element) -> [String] {
        element.children.flatMap { child in
            child.name.local == name
                ? child.attribute(local: "id").map { [$0] } ?? []
                : Self.references(name, in: child)
        }
    }
}
