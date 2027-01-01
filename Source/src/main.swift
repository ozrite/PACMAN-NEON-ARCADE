import AppKit
import WebKit

/// The native macOS wrapper. The game itself lives in Resources/index.html.
final class AppDelegate: NSObject, NSApplicationDelegate {
    private var window: NSWindow?
    private var webView: WKWebView?

    func applicationDidFinishLaunching(_ notification: Notification) {
        let webView = WKWebView(frame: .zero)
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 800, height: 920),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        window.title = "Pac-Man — Asad Rashid"
        window.backgroundColor = NSColor(red: 0.01, green: 0.008, blue: 0.03, alpha: 1)
        window.contentView = webView
        window.contentMinSize = NSSize(width: 560, height: 700)
        window.tabbingMode = .disallowed
        window.center()

        self.webView = webView
        self.window = window
        installMainMenu()
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)

        guard let gameFile = Bundle.main.url(forResource: "index", withExtension: "html") else {
            let alert = NSAlert()
            alert.messageText = "Pac-Man couldn't start"
            alert.informativeText = "The game resource index.html is missing. Rebuild using ./build.sh."
            alert.runModal()
            NSApp.terminate(nil)
            return
        }
        webView.loadFileURL(gameFile, allowingReadAccessTo: gameFile.deletingLastPathComponent())
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        true
    }

    @objc private func newGame() {
        runGame("newGame")
    }

    @objc private func togglePause() {
        runGame("togglePause")
    }

    @objc private func toggleMute() {
        runGame("toggleMute")
    }

    @objc private func toggleHelp() {
        runGame("toggleHelp")
    }

    @objc private func showAbout() {
        NSApp.orderFrontStandardAboutPanel(options: [
            .applicationName: "Pac-Man by Asad Rashid",
            .applicationVersion: "1.0",
            .credits: NSAttributedString(string: "Built by Asad Rashid\n\nGame: HTML, CSS & JavaScript\nNative wrapper: Swift & WKWebView")
        ])
    }

    private func runGame(_ method: String) {
        webView?.evaluateJavaScript("window.PacMan && window.PacMan.\(method)()", completionHandler: nil)
    }

    private func installMainMenu() {
        let mainMenu = NSMenu()

        // Standard application menu: About, Hide and Quit.
        let appMenuItem = NSMenuItem()
        let appMenu = NSMenu(title: "Pac-Man")
        appMenu.addItem(withTitle: "About Pac-Man", action: #selector(showAbout), keyEquivalent: "")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "Hide Pac-Man", action: #selector(NSApplication.hide(_:)), keyEquivalent: "h")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "Quit Pac-Man", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        appMenuItem.submenu = appMenu
        mainMenu.addItem(appMenuItem)

        let gameMenuItem = NSMenuItem()
        let gameMenu = NSMenu(title: "Game")
        gameMenu.addItem(withTitle: "New Game", action: #selector(newGame), keyEquivalent: "n")
        gameMenu.addItem(withTitle: "Pause / Resume", action: #selector(togglePause), keyEquivalent: "p")
        let muteItem = NSMenuItem(title: "Mute / Unmute", action: #selector(toggleMute), keyEquivalent: "")
        muteItem.tag = 2
        gameMenu.addItem(muteItem)
        gameMenuItem.submenu = gameMenu
        mainMenu.addItem(gameMenuItem)

        let helpMenuItem = NSMenuItem()
        let helpMenu = NSMenu(title: "Help")
        helpMenu.addItem(withTitle: "How to Play, Controls & Levels", action: #selector(toggleHelp), keyEquivalent: "?")
        helpMenu.addItem(withTitle: "Credits", action: #selector(showAbout), keyEquivalent: "")
        helpMenuItem.submenu = helpMenu
        mainMenu.addItem(helpMenuItem)

        // Explicit targets keep custom actions on the game controller; standard
        // system actions such as Hide and Quit continue through the responder chain.
        appMenu.items.first?.target = self
        gameMenu.items.forEach { $0.target = self }
        helpMenu.items.forEach { $0.target = self }

        NSApp.mainMenu = mainMenu
        NSApp.helpMenu = helpMenu
    }
}

let application = NSApplication.shared
let delegate = AppDelegate()
application.setActivationPolicy(.regular)
application.delegate = delegate
application.run()
