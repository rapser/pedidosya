import SwiftUI

struct SplashView: View {
    @State private var logoScale: CGFloat  = 0.6
    @State private var logoOpacity: Double = 0

    var body: some View {
        ZStack {
            AppColors.primaryOrange.ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "bag.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundStyle(AppColors.textOnPrimary)
                    .scaleEffect(logoScale)
                    .opacity(logoOpacity)

                Text("PedidosYa")
                    .font(.system(size: 36, weight: .black, design: .rounded))
                    .foregroundStyle(AppColors.textOnPrimary)
                    .opacity(logoOpacity)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                logoScale   = 1.0
                logoOpacity = 1.0
            }
        }
    }
}
