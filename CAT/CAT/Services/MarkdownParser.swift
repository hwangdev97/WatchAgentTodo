import Foundation
import Markdown

nonisolated struct MarkdownParser: Sendable {
    func parse(markdown: String) -> [TodoItem] {
        let document = Document(parsing: markdown)
        var extractor = TodoExtractor()
        extractor.visit(document)
        return extractor.todos
    }

    func parse(contentsOf url: URL) throws -> [TodoItem] {
        let content = try String(contentsOf: url, encoding: .utf8)
        return parse(markdown: content)
    }
}

private struct TodoExtractor: MarkupWalker {
    var todos: [TodoItem] = []
    private var currentDepth = 0

    mutating func visitUnorderedList(_ unorderedList: UnorderedList) {
        currentDepth += 1
        descendInto(unorderedList)
        currentDepth -= 1
    }

    mutating func visitOrderedList(_ orderedList: OrderedList) {
        currentDepth += 1
        descendInto(orderedList)
        currentDepth -= 1
    }

    mutating func visitListItem(_ listItem: ListItem) {
        if let checkbox = listItem.checkbox {
            let text = listItem.children
                .compactMap { child -> String? in
                    if let paragraph = child as? Paragraph {
                        return paragraph.plainText
                    }
                    return nil
                }
                .joined(separator: " ")

            let lineNumber = listItem.range?.lowerBound.line ?? 0

            let item = TodoItem(
                text: text,
                isCompleted: checkbox == .checked,
                indent: max(currentDepth - 1, 0),
                lineNumber: lineNumber
            )
            todos.append(item)
        }
        descendInto(listItem)
    }
}

extension Paragraph {
    var plainText: String {
        children.map { child in
            if let text = child as? Markdown.Text {
                return text.string
            } else if let code = child as? InlineCode {
                return "`\(code.code)`"
            } else if let strong = child as? Strong {
                return strong.plainText
            } else if let emphasis = child as? Emphasis {
                return emphasis.plainText
            }
            return child.format()
        }.joined()
    }
}

extension InlineContainer {
    var plainText: String {
        children.map { child in
            if let text = child as? Markdown.Text {
                return text.string
            }
            return child.format()
        }.joined()
    }
}
