// ___FILEHEADER___

import OversizeResources
import OversizeUI
import SwiftUI

struct ___VARIABLE_modelName___EmptyView: View {
    let filter: ___VARIABLE_modelName___FilterType
    let isSearch: Bool

    private let action: () -> Void

    init(filter: ___VARIABLE_modelName___FilterType, isSearch: Bool, action: @escaping () -> Void) {
        self.filter = filter
        self.isSearch = isSearch
        self.action = action
    }

    var body: some View {
        EmptyStateView(
            image: image,
            title: title,
            subtitle: subtitle
        ) {
            if !isSearch, filter == .standard {
                Button("Add item", action: action)
            }
        }
    }

    private var image: Image? {
        isSearch ? Illustration.Objects.search : filter.emptyStateImage
    }

    private var title: String {
        isSearch ? "Nothing found" : filter.emptyStateTitle
    }

    private var subtitle: String? {
        isSearch ? "Try changing your search" : filter.emptyStateSubtitle
    }
}

#Preview {
    ___VARIABLE_modelName___EmptyView(
        filter: .standard,
        isSearch: false,
        action: {},
    )
}
