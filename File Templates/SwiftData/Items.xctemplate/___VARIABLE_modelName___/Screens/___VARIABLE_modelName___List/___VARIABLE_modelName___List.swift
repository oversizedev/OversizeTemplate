// ___FILEHEADER___

import ___VARIABLE_modelPackage___
import Foundation
import OversizeArchitecture
import OversizeCore
import OversizeResources
import SwiftUI

@Module
public enum ___VARIABLE_modelName___List: ModuleProtocol {}

public struct ___VARIABLE_modelName___ListInput: Sendable {
    public let filterType: ___VARIABLE_modelName___FilterType

    public init(filterType: ___VARIABLE_modelName___FilterType = .standard) {
        self.filterType = filterType
    }
}

public struct ___VARIABLE_modelName___ListOutput: Sendable {
    public init() {}
}

public enum ___VARIABLE_modelName___FilterType: String, CaseIterable, Identifiable, Sendable {
    case standard, archived, favorites

    public var title: String {
        switch self {
        case .standard:
            "All items"
        case .archived:
            "Archived"
        case .favorites:
            "Favorites"
        }
    }

    public var icon: Image {
        switch self {
        case .standard:
            Image.GridsAndLayout.Grid.mini
        case .archived:
            Image.Delivery.Delivery.mini
        case .favorites:
            Image.Base.Star.mini
        }
    }

    public var emptyStateImage: Image? {
        switch self {
        case .standard:
            Illustration.Objects.box
        case .archived:
            Illustration.Objects.Arhive.medium
        case .favorites:
            Illustration.Objects.star
        }
    }

    public var emptyStateTitle: String {
        switch self {
        case .standard:
            "Your list is empty"
        case .archived:
            "No archived items yet"
        case .favorites:
            "No favorite items yet"
        }
    }

    public var emptyStateSubtitle: String? {
        switch self {
        case .standard:
            "Add your first item to get started"
        case .archived:
            "Archive items to see them here"
        case .favorites:
            "Mark items as favorites to see them here"
        }
    }

    public var id: String {
        rawValue
    }
}

public enum ___VARIABLE_modelName___ListDisplayType: String, CaseIterable, Identifiable, Sendable {
    case grid, list

    public var title: String {
        rawValue.capitalizingFirstLetter()
    }

    public var id: String {
        rawValue
    }

    public var icon: Image {
        switch self {
        case .list:
            Image.Editor.BulletedList.mini
        case .grid:
            Image.GridsAndLayout.Grid.mini
        }
    }
}

public enum ___VARIABLE_modelName___ViewOption: String, CaseIterable, Identifiable, Sendable {
    case standard, compact

    public var title: String {
        switch self {
        case .standard:
            "Standard"
        case .compact:
            "Compact"
        }
    }

    public var id: String {
        rawValue
    }
}

public enum ___VARIABLE_modelName___GridSize: String, CaseIterable, Identifiable, Sendable {
    case small, medium, large

    public var title: String {
        switch self {
        case .small:
            "Small"
        case .medium:
            "Medium"
        case .large:
            "Large"
        }
    }

    public var minimumWidth: CGFloat {
        switch self {
        case .small:
            150
        case .medium:
            320
        case .large:
            480
        }
    }

    public var id: String {
        rawValue
    }
}

public extension ___VARIABLE_modelName___SortType {
    var title: String {
        switch self {
        case .name:
            "Name"
        case .date:
            "Date"
        case .popularity:
            "Popularity"
        }
    }
}

public extension ___VARIABLE_modelName___SortOrder {
    var title: String {
        switch self {
        case .ascending:
            "Ascending"
        case .descending:
            "Descending"
        }
    }
}
