# ecma-376

Use this package when you need to read the text of a .docx document or the cell values of an .xlsx workbook, following ECMA-376 (Office Open XML, also ISO/IEC 29500).

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ecma-376", branch: "main")`
- `.product(name: "ECMA 376", package: "ecma-376")`
- `.product(name: "ECMA 376 Wordprocessing", package: "ecma-376")`
- `.product(name: "ECMA 376 Spreadsheet", package: "ecma-376")`

## Products

- `ECMA 376` (library)
- `ECMA 376 Wordprocessing` (library)
- `ECMA 376 Spreadsheet` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ECMA_376

- `ECMA.376` (enum)
- `ECMA.376.1` (enum)
- `ECMA.376.2` (enum)
- `ECMA.376.2.Package` (struct)
- `ECMA.376.2.Package.Error` (enum)
- `ECMA.376.2.Part` (enum)
- `ECMA.376.2.Part.Name` (struct)
- `ECMA.376.2.Relationship` (struct)
- `ECMA.376.2.Relationship.Kind` (struct)
- `ECMA.376.2.Relationship.Mode` (enum)

### ECMA_376_Spreadsheet

- `ECMA.376.1.Spreadsheet` (enum)
- `ECMA.376.1.Spreadsheet.Cell` (struct)
- `ECMA.376.1.Spreadsheet.Cell.Value` (enum)
- `ECMA.376.1.Spreadsheet.Row` (struct)
- `ECMA.376.1.Spreadsheet.Workbook` (struct)
- `ECMA.376.1.Spreadsheet.Worksheet` (struct)

### ECMA_376_Wordprocessing

- `ECMA.376.1.Wordprocessing` (enum)
- `ECMA.376.1.Wordprocessing.Block` (enum)
- `ECMA.376.1.Wordprocessing.Document` (struct)
- `ECMA.376.1.Wordprocessing.Footer` (struct)
- `ECMA.376.1.Wordprocessing.Header` (struct)
- `ECMA.376.1.Wordprocessing.Paragraph` (struct)
- `ECMA.376.1.Wordprocessing.Run` (struct)
- `ECMA.376.1.Wordprocessing.Run.Content` (enum)
- `ECMA.376.1.Wordprocessing.Table` (struct)
- `ECMA.376.1.Wordprocessing.Table.Cell` (struct)
- `ECMA.376.1.Wordprocessing.Table.Row` (struct)
