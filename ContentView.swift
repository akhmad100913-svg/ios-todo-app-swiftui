import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = ToDoViewModel()
    @State private var text = ""

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Новая задача", text: $text)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Button("Добавить") {
                        guard !text.isEmpty else { return }
                        viewModel.addItem(title: text)
                        text = ""
                    }
                }
                .padding()

                List {
                    ForEach(viewModel.items) { item in
                        Text(item.title)
                    }
                    .onDelete(perform: viewModel.deleteItem)
                }
            }
            .navigationTitle("To‑Do")
        }
    }
}
