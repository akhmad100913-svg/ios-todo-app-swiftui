import Foundation

class ToDoViewModel: ObservableObject {
    @Published var items: [ToDoItem] = [] {
        didSet {
            saveItems()
        }
    }

    let key = "todo_items"

    init() {
        loadItems()
    }

    func addItem(title: String) {
        let newItem = ToDoItem(title: title)
        items.append(newItem)
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func saveItems() {
        if let encoded = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }

    func loadItems() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([ToDoItem].self, from: data) {
            items = decoded
        }
    }
}
