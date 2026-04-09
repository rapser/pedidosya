import SwiftUI
internal import Combine

struct BannerCarouselView: View {
    let banners: [BannerUI]
    @State private var currentIndex = 0
    private let timer = Timer.publish(every: 4, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 8) {
            TabView(selection: $currentIndex) {
                ForEach(Array(banners.enumerated()), id: \.element.id) { index, banner in
                    BannerSlide(banner: banner)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 160)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(.horizontal, 16)
            .onReceive(timer) { _ in
                withAnimation(.easeInOut) {
                    currentIndex = (currentIndex + 1) % banners.count
                }
            }

            // Dots indicator
            HStack(spacing: 5) {
                ForEach(banners.indices, id: \.self) { i in
                    Capsule()
                        .fill(i == currentIndex ? AppColors.primaryOrange : AppColors.divider)
                        .frame(width: i == currentIndex ? 18 : 6, height: 6)
                        .animation(.spring(response: 0.3), value: currentIndex)
                }
            }
        }
    }
}

private struct BannerSlide: View {
    let banner: BannerUI

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RemoteImageView(url: banner.imageURL, placeholderIcon: "photo.fill")
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            LinearGradient(
                colors: [.black.opacity(0.55), .clear],
                startPoint: .bottom,
                endPoint: .center
            )
            .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 2) {
                Text(banner.title)
                    .font(.system(size: 20, weight: .black))
                    .foregroundStyle(.white)
                Text(banner.subtitle)
                    .font(AppFonts.bodySmall())
                    .foregroundStyle(.white.opacity(0.9))
            }
            .padding(14)
        }
    }
}
