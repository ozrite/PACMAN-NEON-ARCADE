import AppKit

let size: CGFloat = 1024
let image = NSImage(size: NSSize(width: size, height: size))
image.lockFocus()

guard let context = NSGraphicsContext.current?.cgContext else {
    fatalError("Could not create graphics context")
}

let background = CGPath(
    roundedRect: CGRect(x: 72, y: 72, width: 880, height: 880),
    cornerWidth: 192,
    cornerHeight: 192,
    transform: nil
)
context.setFillColor(NSColor(red: 0.025, green: 0.05, blue: 0.14, alpha: 1).cgColor)
context.addPath(background)
context.fillPath()

context.setStrokeColor(NSColor(red: 0.18, green: 0.48, blue: 1, alpha: 1).cgColor)
context.setLineWidth(22)
context.addPath(background)
context.strokePath()

let center = CGPoint(x: 390, y: 512)
let pac = NSBezierPath()
pac.move(to: center)
pac.appendArc(withCenter: center, radius: 300, startAngle: 35, endAngle: 325, clockwise: false)
pac.close()
NSColor(red: 1, green: 0.85, blue: 0.24, alpha: 1).setFill()
pac.fill()

NSColor(red: 0.03, green: 0.04, blue: 0.1, alpha: 1).setFill()
NSBezierPath(ovalIn: CGRect(x: 425, y: 680, width: 56, height: 56)).fill()

NSColor(red: 1, green: 0.81, blue: 0.45, alpha: 1).setFill()
for x in [790.0, 905.0] {
    NSBezierPath(ovalIn: CGRect(x: x - 22, y: 512 - 22, width: 44, height: 44)).fill()
}

image.unlockFocus()

guard let data = image.tiffRepresentation,
      let bitmap = NSBitmapImageRep(data: data),
      let png = bitmap.representation(using: .png, properties: [:]) else {
    fatalError("Could not encode PNG")
}

let directory = FileManager.default.currentDirectoryPath + "/AppIcon.iconset"
try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
do {
    try png.write(to: URL(fileURLWithPath: directory + "/icon_512x512@2x.png"))
} catch {
    fatalError(error.localizedDescription)
}
print(directory + "/icon_512x512@2x.png")
