import SwiftUI

private struct SetupTask: Identifiable {
    let id: Int
    let title: String
    let detail: String
}

struct HomeView: View {
    @AppStorage("mono.completed") private var completedRaw = ""
    private let tasks = [
        SetupTask(id: 0, title: "Escolher um visual monocromático", detail: "Mantenha preto, branco e tons de cinza como paleta principal."),
        SetupTask(id: 1, title: "Preparar os ícones", detail: "Use Atalhos para criar ícones personalizados dos apps escolhidos."),
        SetupTask(id: 2, title: "Organizar a tela inicial", detail: "Deixe apenas os apps essenciais e agrupe o restante na Biblioteca de Apps."),
        SetupTask(id: 3, title: "Adicionar widgets discretos", detail: "Prefira widgets simples, com pouco texto e sem cores fortes."),
        SetupTask(id: 4, title: "Ajustar a tela bloqueada", detail: "Escolha fontes e widgets nativos que combinem com a paleta."),
        SetupTask(id: 5, title: "Revisar o resultado", detail: "Confira legibilidade, contraste e acesso rápido aos apps.")
    ]

    private var completed: Set<Int> {
        Set(completedRaw.split(separator: ",").compactMap { Int($0) })
    }

    private var progress: Double {
        tasks.isEmpty ? 0 : Double(completed.count) / Double(tasks.count)
    }

    private func toggle(_ id: Int) {
        var next = completed
        if next.contains(id) { next.remove(id) } else { next.insert(id) }
        completedRaw = next.sorted().map(String.init).joined(separator: ",")
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    HStack {
                        Text("MONOCHROME")
                            .font(.system(size: 11, weight: .semibold, design: .monospaced))
                            .tracking(3)
                            .foregroundStyle(.white.opacity(0.58))
                        Spacer()
                        Image(systemName: "circle.lefthalf.filled")
                            .foregroundStyle(.white.opacity(0.7))
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("@spinugl0ck")
                            .font(.system(size: 34, weight: .light, design: .rounded))
                            .foregroundStyle(.white)
                        Text("MENOS RUÍDO. MAIS IDENTIDADE.")
                            .font(.system(size: 10, weight: .medium, design: .monospaced))
                            .tracking(2.2)
                            .foregroundStyle(.white.opacity(0.48))
                    }
                    .padding(.top, 16)

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("CONFIGURAÇÃO")
                                .font(.system(size: 10, weight: .semibold, design: .monospaced))
                                .tracking(2)
                            Spacer()
                            Text("\(completed.count)/\(tasks.count)")
                                .monospacedDigit()
                                .foregroundStyle(.white.opacity(0.6))
                        }
                        GeometryReader { proxy in
                            ZStack(alignment: .leading) {
                                Capsule().fill(.white.opacity(0.12))
                                Capsule().fill(.white).frame(width: proxy.size.width * progress)
                            }
                        }
                        .frame(height: 3)
                    }

                    VStack(spacing: 0) {
                        ForEach(tasks) { task in
                            Button { toggle(task.id) } label: {
                                HStack(alignment: .top, spacing: 14) {
                                    Image(systemName: completed.contains(task.id) ? "checkmark.circle.fill" : "circle")
                                        .font(.system(size: 20, weight: .light))
                                        .foregroundStyle(completed.contains(task.id) ? .white : .white.opacity(0.38))
                                        .padding(.top, 1)
                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(task.title)
                                            .font(.system(size: 15, weight: .medium))
                                            .foregroundStyle(.white)
                                        Text(task.detail)
                                            .font(.system(size: 12))
                                            .foregroundStyle(.white.opacity(0.48))
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                    Spacer(minLength: 0)
                                }
                                .padding(.vertical, 17)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            if task.id != tasks.last?.id {
                                Rectangle().fill(.white.opacity(0.1)).frame(height: 1)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("NOTA")
                            .font(.system(size: 10, weight: .semibold, design: .monospaced))
                            .tracking(2)
                            .foregroundStyle(.white.opacity(0.5))
                        Text("O iOS protege a personalização do sistema. Este app orienta ajustes manuais e não altera seu papel de parede nem acessa suas contas.")
                            .font(.system(size: 12))
                            .foregroundStyle(.white.opacity(0.58))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))

                    HStack {
                        Text("DESIGN • PRIVACIDADE • CONTROLE")
                        Spacer()
                        Text("01 / 01")
                    }
                    .font(.system(size: 8, weight: .medium, design: .monospaced))
                    .tracking(1)
                    .foregroundStyle(.white.opacity(0.32))
                    .padding(.bottom, 24)
                }
                .padding(.horizontal, 24)
                .padding(.top, 22)
            }
        }
        .tint(.white)
    }
}
