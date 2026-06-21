import SwiftUI

struct AICoachView: View {
    @StateObject private var vm = AICoachVM()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(vm.messages) { message in
                                ChatBubble(message: message)
                                    .id(message.id)
                            }

                            if vm.isThinking {
                                HStack {
                                    ProgressView()
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(Color.mutedCard, in: RoundedRectangle(cornerRadius: 18))
                                    Spacer(minLength: 60)
                                }
                            }
                        }
                        .padding()
                    }
                    .onChange(of: vm.messages.count) { _ in
                        if let last = vm.messages.last {
                            withAnimation {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }

                HStack(spacing: 12) {
                    TextField("Message your health coach...", text: $vm.inputText)
                        .textFieldStyle(.plain)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.mutedCard, in: RoundedRectangle(cornerRadius: 22))

                    Button(action: vm.sendMessage) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title2)
                    }
                    .disabled(vm.inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || vm.isThinking)
                }
                .padding()
                .background(Color.mutedBackground)
            }
            .background(Color.mutedBackground)
            .navigationTitle("AI Coach")
        }
    }
}

#Preview {
    AICoachView()
        .environmentObject(ThemeManager())
}
