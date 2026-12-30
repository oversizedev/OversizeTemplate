// ___FILEHEADER___

import ___VARIABLE_modelPackage___
import FactoryKit
import NavigatorUI
import ObservableDefaults
import Observation
import OversizeCore
import OversizeKit
import OversizeArchitecture
import OversizeNavigation
import SwiftUI

@Observable
public final class ___VARIABLE_modelName___EditViewState: ViewStateProtocol {
    /// Forms
    public var name: String = .init()
    public var note: String = .init()
    public var color: Color = .blue
    public var url: URL?
    public var date: Date?
    #if os(macOS)
    public var image: NSImage?
    #else
    public var image: UIImage?
    #endif

    /// User Interface
    public var ___VARIABLE_modelVariableName___State: LoadingState<___VARIABLE_modelName___> = .idle
    public var focusedField: FocusField?
    public var isSaving: Bool = .init()
    public var isDismissed: Bool = .init()
    public var isEmptyForm: Bool = true
    public var isValidForm: Bool = false
    public var hud: OversizeNavigation.HUD?

    /// Constants
    public let source: ___VARIABLE_modelName___EditInput.Source?
    public let ___VARIABLE_modelVariableName___Id: UUID

    /// View
    var title: String {
        if source == nil {
            "Create ___VARIABLE_modelVariableName___"
        } else {
            "Edit \(___VARIABLE_modelVariableName___State.result?.name ?? "")"
        }
    }

    /// Initialization
    public init(input: ___VARIABLE_modelName___Edit.Input?) {
        source = input?.source
        switch input?.source {
        case let .___VARIABLE_modelVariableName___(___VARIABLE_modelVariableName___):
            ___VARIABLE_modelVariableName___Id = ___VARIABLE_modelVariableName___.id
            ___VARIABLE_modelVariableName___State = .result(___VARIABLE_modelVariableName___)
            setFields(___VARIABLE_modelVariableName___: ___VARIABLE_modelVariableName___)
        case let .id(id):
            ___VARIABLE_modelVariableName___Id = id
        case .none:
            ___VARIABLE_modelVariableName___Id = UUID()
        }
    }
}

// MARK: - User Actions

public extension ___VARIABLE_modelName___EditViewState {
    func setFields(___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) {
        name = ___VARIABLE_modelVariableName___.name
        note = ___VARIABLE_modelVariableName___.note ?? ""
        color = ___VARIABLE_modelVariableName___.color
        date = ___VARIABLE_modelVariableName___.date
        if let data = ___VARIABLE_modelVariableName___.imageData {
            #if os(macOS)
            image = NSImage(data: data)
            #else
            image = UIImage(data: data)
            #endif
        }
    }
}

// MARK: - Supporting types

public extension ___VARIABLE_modelName___EditViewState {
    /// FocusFields
    enum FocusField: String, Hashable, Sendable {
        case name, note, url
    }
}
