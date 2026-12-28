import SwiftUI

struct EyeDrawing: View {
    var body: some View {
        GeometryReader { proxy in
            let size = min(proxy.size.width, proxy.size.height)
            ZStack {
                Ellipse()
                    .fill(.white)
                    .frame(width: size, height: size * 0.66)
                    .overlay {
                        Ellipse().stroke(Color.red, lineWidth: size * 0.055)
                    }
                Circle()
                    .fill(Color(red: 0.92, green: 0.02, blue: 0.08))
                    .frame(width: size * 0.39, height: size * 0.39)
                Circle()
                    .fill(.black)
                    .frame(width: size * 0.20, height: size * 0.20)
                Circle()
                    .fill(.white)
                    .frame(width: size * 0.075, height: size * 0.075)
                    .offset(x: -size * 0.065, y: -size * 0.07)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .accessibilityLabel("红色眼睛")
    }
}
