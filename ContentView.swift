import SwiftUI
import UIKit
import UniformTypeIdentifiers

@main
struct GmailMacroApp: App {
    var body: some Scene {
        WindowGroup { ContentView().preferredColorScheme(.dark) }
    }
}

struct ContentView: View {
    @State private var speed = "Flash"
    @State private var selectedNote = "Alege un Notepad"
    @State private var noteText = ""
    @State private var showingImporter = false
    @State private var status = ""
    private let replies = [
        ("auto", "back ce auto boule"),
        ("script", "back ce script visezi imbicilule"),
        ("macro", "back ce macro ma")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    HStack(spacing: 12) {
                        Image(systemName: "envelope.fill").font(.largeTitle).foregroundStyle(.blue)
                            .frame(width: 54, height: 54).background(.white, in: RoundedRectangle(cornerRadius: 15))
                        VStack(alignment: .leading) {
                            Text("GMAIL MACRO").font(.headline.bold())
                            Text("iPhone Macro Control").font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text("READY").font(.caption.bold()).foregroundStyle(.green)
                    }
                    panel("⚡ SPEED MODE") {
                        HStack {
                            ForEach(["Safe", "Flash", "Fast Safe"], id: \.self) { item in
                                Button(item) { speed = item }
                                    .frame(maxWidth: .infinity).padding(10)
                                    .background(speed == item ? Color.blue : Color.gray.opacity(0.2))
                                    .clipShape(RoundedRectangle(cornerRadius: 9))
                            }
                        }
                    }
                    panel("📁 TEXT SOURCE") {
                        Button("📂  \(selectedNote)") { showingImporter = true }
                            .frame(maxWidth: .infinity, alignment: .leading).padding(12)
                            .background(Color.gray.opacity(0.2), in: RoundedRectangle(cornerRadius: 9))
                        TextEditor(text: $noteText).frame(minHeight: 100)
                            .scrollContentBackground(.hidden).padding(6)
                            .background(Color.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 9))
                        Button("Copy text") {
                            UIPasteboard.general.string = noteText
                            status = "Text copied. Paste it into Discord."
                        }.buttonStyle(.borderedProminent)
                    }
                    panel("🤖 AUTO REPLIES") {
                        ForEach(replies, id: \.0) { trigger, response in
                            HStack {
                                Text(trigger).bold().foregroundStyle(.cyan)
                                Text("→")
                                Text(response)
                                Spacer()
                                Button {
                                    UIPasteboard.general.string = response
                                    status = "Copied reply for \(trigger)"
                                } label: { Image(systemName: "doc.on.doc") }
                            }.font(.caption)
                        }
                    }
                    panel("⌨️ SHORTCUTS & TIMING") {
                        row("Start shortcut", "M · hold 3 seconds")
                        row("Stop shortcut", "N · hold 3 seconds")
                        row("Send delay", "7 seconds")
                        row("Speed", speed)
                    }
                    if !status.isEmpty { Text(status).font(.caption).foregroundStyle(.green) }
                    Text("iOS does not allow ordinary apps to monitor global M/N shortcuts or send messages inside Discord in the background. Choose text here and copy it for manual pasting.")
                        .font(.caption2).foregroundStyle(.secondary)
                }.padding()
            }
            .background(Color(red: 0.06, green: 0.08, blue: 0.12))
            .toolbar(.hidden, for: .navigationBar)
            .fileImporter(isPresented: $showingImporter, allowedContentTypes: [.plainText, .text]) { result in
                if case .success(let urls) = result, let url = urls.first {
                    let access = url.startAccessingSecurityScopedResource()
                    defer { if access { url.stopAccessingSecurityScopedResource() } }
                    do {
                        noteText = try String(contentsOf: url, encoding: .utf8)
                        selectedNote = url.lastPathComponent
                        status = "Loaded \(url.lastPathComponent)"
                    } catch { status = "Could not read file." }
                }
            }
        }
    }

    private func panel<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.caption.bold()).foregroundStyle(.secondary)
            content()
        }.padding(16).frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(red: 0.11, green: 0.13, blue: 0.19), in: RoundedRectangle(cornerRadius: 18))
    }

    private func row(_ a: String, _ b: String) -> some View {
        HStack { Text(a).foregroundStyle(.secondary); Spacer(); Text(b).bold() }.font(.caption)
    }
}
