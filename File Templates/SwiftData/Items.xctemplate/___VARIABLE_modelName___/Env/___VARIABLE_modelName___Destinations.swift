// ___FILEHEADER___

import ___VARIABLE_modelPackage___
import Foundation
import OversizeArchitecture

public enum ___VARIABLE_modelName___Destinations: Hashable, Sendable {
    case ___VARIABLE_modelPluralVariableName___List
    case ___VARIABLE_modelPluralVariableName___Archive
    case ___VARIABLE_modelPluralVariableName___Favorites
    case ___VARIABLE_modelVariableName___Details(id: UUID)
    case ___VARIABLE_modelVariableName___Details___VARIABLE_modelName___(___VARIABLE_modelVariableName___: ___VARIABLE_modelName___)
    case ___VARIABLE_modelVariableName___Create(onSave: Callback<___VARIABLE_modelName___>? = nil)
    case ___VARIABLE_modelVariableName___EditId(id: UUID, onSave: Callback<___VARIABLE_modelName___>? = nil)
    case ___VARIABLE_modelVariableName___Edit(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___, onSave: Callback<___VARIABLE_modelName___>? = nil)
}
