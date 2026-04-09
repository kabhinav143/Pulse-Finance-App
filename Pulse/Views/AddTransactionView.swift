import SwiftUI

struct AddTransactionView: View {

    @EnvironmentObject var vm: TransactionViewModel
    @Environment(\.dismiss) var dismiss

    @State private var type: TransactionType = .expense
    @State private var amount: String = ""
    @State private var selectedCategory: String = "Dining"
    @State private var date: Date = Date()
    @State private var note: String = ""

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {

                    header
                    typeToggle
                    amountSection
                    categorySection
                    dateNoteSection
                    receiptSection
                    saveButton
                }
                .padding()
            }
        }
    }
}


extension AddTransactionView {

    var header: some View {
        HStack {

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .foregroundColor(.white)
            }

            Spacer()

            Text("New Transaction")
                .foregroundColor(.white)
                .font(.headline)

            Spacer()

            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 35, height: 35)
        }
    }
}


extension AddTransactionView {

    var typeToggle: some View {
        HStack {

            toggleButton(title: "Expense", isSelected: type == .expense) {
                type = .expense
            }

            toggleButton(title: "Income", isSelected: type == .income) {
                type = .income
            }
        }
        .padding(4)
        .background(AppColors.card)
        .cornerRadius(16)
    }

    func toggleButton(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding()
                .background(isSelected ? Color.white.opacity(0.1) : Color.clear)
                .cornerRadius(12)
                .foregroundColor(.white)
        }
    }
}


extension AddTransactionView {

    var amountSection: some View {
        VStack(spacing: 10) {

            Text("Transaction Amount")
                .foregroundColor(.gray)

            HStack {
                Text("$")
                    .foregroundColor(.purple)
                    .font(.largeTitle)

                TextField("0.00", text: $amount)
                    .keyboardType(.decimalPad)
                    .font(.system(size: 42, weight: .bold))
                    .foregroundColor(.white)
            }

            Rectangle()
                .fill(AppColors.gradient)
                .frame(height: 2)
        }
    }
}


extension AddTransactionView {

    var categorySection: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("CATEGORY")
                .foregroundColor(.gray)

            HStack(spacing: 16) {
                ForEach(defaultCategories) { cat in
                    VStack(spacing: 8) {

                        Image(systemName: cat.icon)
                            .foregroundColor(cat.color)
                            .font(.title3)

                        Text(cat.name)
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .frame(width: 70, height: 70)
                    .background(
                        selectedCategory == cat.name
                        ? Color.white.opacity(0.1)
                        : AppColors.card
                    )
                    .cornerRadius(16)
                    .onTapGesture {
                        selectedCategory = cat.name
                    }
                }
            }
        }
    }
}


extension AddTransactionView {

    var dateNoteSection: some View {
        VStack(spacing: 16) {

            HStack {
                Image(systemName: "calendar")

                DatePicker("", selection: $date, displayedComponents: .date)
                    .labelsHidden()
                    .foregroundColor(.white)

                Spacer()
            }
            .padding()
            .background(AppColors.card)
            .cornerRadius(16)

            VStack(alignment: .leading, spacing: 8) {

                Text("Note")
                    .foregroundColor(.gray)

                TextField("What was this for?", text: $note)
                    .foregroundColor(.white)
            }
            .padding()
            .background(AppColors.card)
            .cornerRadius(16)
        }
    }
}


extension AddTransactionView {

    var receiptSection: some View {
        HStack {
            Image(systemName: "camera")
            Text("Add Receipt")
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [5]))
        )
    }
}


extension AddTransactionView {

    var saveButton: some View {
        Button {

            guard let amountValue = Double(amount), amountValue > 0 else { return }

            // 🔥 Haptic feedback
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()

            vm.addTransaction(
                amount: amountValue,
                type: type,
                category: selectedCategory,
                date: date,
                note: note
            )

            dismiss()

        } label: {
            Text("Save Transaction")
                .frame(maxWidth: .infinity)
                .padding()
                .background(AppColors.gradient)
                .foregroundColor(.white)
                .cornerRadius(20)
        }
    }
}
