import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    let displayID = "BF8F6D37-52AB-49AE-A41F-DCB275333221"
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let image = NSImage(contentsOfFile: "/Users/jeffnunn/Projects/Resoluter/icon.png") {
            image.size = NSSize(width: 18, height: 18)
            statusItem.button?.image = image
        }
        
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Full Width (3440x1440)", action: #selector(setFull), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Half Width (1720x720)", action: #selector(setHalf), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        
        let moreItem = NSMenuItem(title: "More...", action: nil, keyEquivalent: "")
        let moreMenu = NSMenu()
        moreMenu.addItem(NSMenuItem(title: "2560x1080 @ 60Hz", action: #selector(setRes2560), keyEquivalent: ""))
        moreMenu.addItem(NSMenuItem(title: "1920x1080 @ 60Hz", action: #selector(setRes1920), keyEquivalent: ""))
        moreMenu.addItem(NSMenuItem(title: "1280x720 @ 60Hz", action: #selector(setRes1280), keyEquivalent: ""))
        moreItem.submenu = moreMenu
        menu.addItem(moreItem)
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu
    }
    
    @objc func setFull() {
        run("displayplacer \"id:\(displayID) res:3440x1440 hz:50 color_depth:8 enabled:true scaling:off origin:(0,0) degree:0\"")
    }
    
    @objc func setHalf() {
        run("displayplacer \"id:\(displayID) res:1720x720 hz:50 color_depth:8 enabled:true scaling:off origin:(0,0) degree:0\"")
    }
    
    @objc func setRes2560() {
        run("displayplacer \"id:\(displayID) res:2560x1080 hz:60 color_depth:8 enabled:true scaling:off origin:(0,0) degree:0\"")
    }
    
    @objc func setRes1920() {
        run("displayplacer \"id:\(displayID) res:1920x1080 hz:60 color_depth:8 enabled:true scaling:off origin:(0,0) degree:0\"")
    }
    
    @objc func setRes1280() {
        run("displayplacer \"id:\(displayID) res:1280x720 hz:60 color_depth:8 enabled:true scaling:off origin:(0,0) degree:0\"")
    }
    
    func run(_ command: String) {
        let task = Process()
        task.launchPath = "/bin/sh"
        task.arguments = ["-c", command]
        task.launch()
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()
