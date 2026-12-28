import AppKit
import PDFKit
let cards = try JSONDecoder().decode([[String]].self, from: FileHandle.standardInput.readDataToEndOfFile())
func color(_ hex:Int) -> NSColor {
    NSColor(srgbRed: CGFloat(hex>>16)/255, green: CGFloat((hex>>8)&255)/255, blue: CGFloat(hex&255)/255, alpha: 1)
}
let mint = color(0x59e2d6), gold = color(0xffbd56)
func text(_ s:String, _ rect:NSRect, _ size:CGFloat, _ ink:NSColor, _ weight:NSFont.Weight = .semibold) {
    var n = size
    let style = NSMutableParagraphStyle()
    style.lineBreakMode = .byWordWrapping
    while n > 12 {
        let a = NSAttributedString(string:s, attributes:[.font:NSFont.systemFont(ofSize:n,weight:weight),.foregroundColor:ink,.paragraphStyle:style])
        let box = a.boundingRect(with:rect.size.replacingHeight(),options:[.usesLineFragmentOrigin,.usesFontLeading])
        if box.height <= rect.height && box.width <= rect.width+1 {
            a.draw(with:NSRect(x:rect.minX,y:rect.midY-ceil(box.height)/2,width:rect.width,height:ceil(box.height)+1),options:[.usesLineFragmentOrigin,.usesFontLeading])
            return
        }
        n -= 1
    }
    fatalError(s)
}
extension NSSize { func replacingHeight() -> NSSize { NSSize(width:width,height:3000) } }
for c in cards {
    let bitmap = NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:1200,pixelsHigh:630,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep:bitmap)
    color(0x10334a).setFill();NSRect(x:0,y:0,width:1200,height:630).fill()
    color(0x17465b).setFill();NSBezierPath(ovalIn:NSRect(x:740,y:5,width:620,height:620)).fill()
    let home = c[0]=="home"
    text(home ? "HUMAN–COMPUTER INTERACTION" : c[2].uppercased(),NSRect(x:68,y:506,width:700,height:58),28,mint)
    text(c[1],NSRect(x:65,y:home ? 316:145,width:688,height:home ? 155:325),home ? 75:63,.white,.bold)
    if home {text("Associate Research Fellow\nNingbo Institute of Digital Twin\nEastern Institute of Technology",NSRect(x:68,y:148,width:685,height:155),32,.white,.regular)}
    gold.setFill();NSRect(x:68,y:110,width:66,height:6).fill()
    text(home ? "junweis.github.io" : "Junwei Sun    /    junweis.github.io",NSRect(x:68,y:38,width:700,height:57),26,mint)
    if !c[3].isEmpty {
        let page = PDFDocument(url:URL(fileURLWithPath:c[3]))!.page(at:0)!
        let img = page.thumbnail(of:NSSize(width:700,height:920),for:.cropBox)
        let k = min(355/img.size.width,480/img.size.height)
        img.draw(in:NSRect(x:966-img.size.width*k/2,y:315-img.size.height*k/2,width:img.size.width*k,height:img.size.height*k))
    } else {
        let img = NSImage(contentsOfFile:"images/profile.jpg")!
        let side = min(img.size.width,img.size.height)
        let rect = NSRect(x:787,y:138,width:354,height:354)
        NSBezierPath(ovalIn:rect).addClip()
        img.draw(in:rect,from:NSRect(x:(img.size.width-side)/2,y:(img.size.height-side)/2,width:side,height:side),operation:.sourceOver,fraction:1)
    }
    NSGraphicsContext.current = nil
    try bitmap.representation(using:.jpeg,properties:[.compressionFactor:0.87])!.write(to:URL(fileURLWithPath:"images/share/"+c[0]+".jpg"))
}
