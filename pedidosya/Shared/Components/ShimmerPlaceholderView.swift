import SwiftUI

struct ShimmerPlaceholderView: View {
    var cornerRadius: CGFloat = 8
    @State private var phase: CGFloat = -1

    var body: some View {
        GeometryReader { geo in
            LinearGradient(
                colors: [
                    AppColors.backgroundGray,
                    AppColors.divider,
                    AppColors.backgroundGray
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(width: geo.size.width * 3)
            .offset(x: phase * geo.size.width * 2)
            .animation(
                .linear(duration: 1.4).repeatForever(autoreverses: false),
                value: phase
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        .onAppear { phase = 1 }
    }
}
