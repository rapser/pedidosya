import SwiftUI

struct RemoteImageView: View {
    let url: String
    var contentMode: ContentMode = .fill
    var cornerRadius: CGFloat = 8
    var placeholderIcon: String = "storefront"

    var body: some View {
        AsyncImage(url: URL(string: url)) { phase in
            switch phase {
            case .empty:
                ShimmerPlaceholderView(cornerRadius: cornerRadius)
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            case .failure:
                PlaceholderImageView(
                    systemIcon: placeholderIcon,
                    cornerRadius: cornerRadius
                )
            @unknown default:
                PlaceholderImageView(
                    systemIcon: placeholderIcon,
                    cornerRadius: cornerRadius
                )
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}
