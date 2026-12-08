import SwiftUI
import UIKit

struct PanelItem: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
}

struct ContentView: View {
    @State private var on: Set<UUID> = []
    @State private var message = "جاهز — دوس على زر"

    private let items: [PanelItem] = [
        .init(icon: "🎯", title: "AIM"),
        .init(icon: "🏃", title: "SPEED"),
        .init(icon: "🪽", title: "FLY"),
        .init(icon: "🧱", title: "WALL"),
        .init(icon: "⚡", title: "TELE"),
        .init(icon: "👻", title: "GHOST")
    ]

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        VStack(spacing: 16) {
            Text("LAZ X PANEL")
                .font(.system(size: 30, weight: .black, design: .rounded))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.cyan, .purple, .pink],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .padding(.top, 8)

            Text("أزرار تجريبية — واجهة فقط")
                .font(.footnote)
                .foregroundStyle(.secondary)

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(items) { item in
                    Button {
                        toggle(item)
                    } label: {
                        VStack(spacing: 6) {
                            Text(item.icon)
                                .font(.system(size: 26))
                            Text(item.title)
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                        }
                        .frame(maxWidth: .infinity, minHeight: 74)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(on.contains(item.id)
                                      ? Color.green.opacity(0.28)
                                      : Color.cyan.opacity(0.14))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(on.contains(item.id)
                                        ? Color.green
                                        : Color.cyan.opacity(0.5),
                                        lineWidth: 1)
                        )
                        .foregroundStyle(.primary)
                    }
                    .buttonStyle(.plain)
                }
            }

            Text(message)
                .font(.system(size: 12, weight: .semibold, design: .monospaced))
                .frame(maxWidth: .infinity)
                .padding(10)
                .background(Color.black.opacity(0.35))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .foregroundStyle(.green)

            Button {
                on.removeAll()
                message = "تم إيقاف الكل"
                UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
            } label: {
                Text("إيقاف الكل")
                    .font(.system(size: 15, weight: .bold))
                    .frame(maxWidth: .infinity, minHeight: 46)
                    .background(Color.red.opacity(0.25))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)

            Spacer()
        }
        .padding(16)
        .environment(\.layoutDirection, .rightToLeft)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.02, green: 0.02, blue: 0.06),
                    Color(red: 0.08, green: 0.04, blue: 0.14)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .preferredColorScheme(.dark)
    }

    private func toggle(_ item: PanelItem) {
        if on.contains(item.id) {
            on.remove(item.id)
            message = "OFF — \(item.title)"
        } else {
            on.insert(item.id)
            message = "ON — \(item.title)"
        }
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
