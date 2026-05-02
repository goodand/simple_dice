import SwiftUI

struct ContentView: View {
    @State private var currentValue = Int.random(in: 1...6)
    @State private var rollCount = 0
    @State private var isRolling = false

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            VStack(spacing: 12) {
                Text("Dice Roller")
                    .font(.largeTitle.bold())

                Text("Value: \(currentValue)")
                    .font(.title3.monospacedDigit())
                    .foregroundStyle(.secondary)
            }

            DiceFace(value: currentValue)
                .frame(width: 180, height: 180)
                .rotationEffect(.degrees(isRolling ? 12 : 0))
                .scaleEffect(isRolling ? 0.94 : 1)
                .animation(.spring(response: 0.28, dampingFraction: 0.55), value: isRolling)
                .accessibilityLabel("Dice value \(currentValue)")

            Text("Rolls: \(rollCount)")
                .font(.headline.monospacedDigit())
                .foregroundStyle(.secondary)

            Button {
                rollDice()
            } label: {
                Label("Roll", systemImage: "arrow.triangle.2.circlepath")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal, 48)

            Spacer()
        }
        .padding()
        .background(
            LinearGradient(
                colors: [Color(.systemBackground), Color(.secondarySystemBackground)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    private func rollDice() {
        isRolling = true
        currentValue = Int.random(in: 1...6)
        rollCount += 1

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.16) {
            isRolling = false
        }
    }
}

private struct DiceFace: View {
    let value: Int

    private var pipPositions: [Alignment] {
        switch value {
        case 1:
            return [.center]
        case 2:
            return [.topLeading, .bottomTrailing]
        case 3:
            return [.topLeading, .center, .bottomTrailing]
        case 4:
            return [.topLeading, .topTrailing, .bottomLeading, .bottomTrailing]
        case 5:
            return [.topLeading, .topTrailing, .center, .bottomLeading, .bottomTrailing]
        default:
            return [.topLeading, .topTrailing, .leading, .trailing, .bottomLeading, .bottomTrailing]
        }
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(.white)
                .shadow(color: .black.opacity(0.18), radius: 18, y: 10)

            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .strokeBorder(.black.opacity(0.08), lineWidth: 2)

            ForEach(Array(pipPositions.enumerated()), id: \.offset) { _, alignment in
                Pip()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
                    .padding(34)
            }
        }
    }
}

private struct Pip: View {
    var body: some View {
        Circle()
            .fill(.black)
            .frame(width: 28, height: 28)
    }
}
