// ___FILEHEADER___

import ___VARIABLE_modelPackage___
import NavigatorUI
import OversizeNavigation
import SwiftUI

extension ___VARIABLE_modelName___Destinations: NavigationDestination {
    public var body: some View {
        switch self {
        case .___VARIABLE_modelPluralVariableName___List:
            ___VARIABLE_modelName___List.build()
        case .___VARIABLE_modelPluralVariableName___Archive:
            ___VARIABLE_modelName___List.build(input: .init(filterType: .archived))
        case .___VARIABLE_modelPluralVariableName___Favorites:
            ___VARIABLE_modelName___List.build(input: .init(filterType: .favorites))
        case let .___VARIABLE_modelVariableName___Details(id):
            ___VARIABLE_modelName___Detail.build(input: .init(id: id))
        case let .___VARIABLE_modelVariableName___Details___VARIABLE_modelName___(___VARIABLE_modelVariableName___: ___VARIABLE_modelVariableName___):
            ___VARIABLE_modelName___Detail.build(input: .init(___VARIABLE_modelVariableName___: ___VARIABLE_modelVariableName___))
        case let .___VARIABLE_modelVariableName___Create(onSave):
            ___VARIABLE_modelName___Edit.build(input: .init(), output: .init(onSave: onSave))
        case let .___VARIABLE_modelVariableName___EditId(id: id, onSave: onSave):
            ___VARIABLE_modelName___Edit.build(input: .init(id: id), output: .init(onSave: onSave))
        case let .___VARIABLE_modelVariableName___Edit(___VARIABLE_modelVariableName___, onSave: onSave):
            ___VARIABLE_modelName___Edit.build(input: .init(___VARIABLE_modelVariableName___: ___VARIABLE_modelVariableName___), output: .init(onSave: onSave))
        }
    }

    public var method: NavigationMethod {
        switch self {
        case .___VARIABLE_modelVariableName___Create, .___VARIABLE_modelVariableName___Edit, .___VARIABLE_modelVariableName___EditId:
            .managedSheet
        default:
            .push
        }
    }
}
