// ___FILEHEADER___

import ___VARIABLE_modelPackage___
import FactoryKit
import OversizeCore
import OversizeKit
import OversizeArchitecture
import OversizeUI
import SwiftUI

@ViewModel(module: ___VARIABLE_modelName___Edit.self)
public actor ___VARIABLE_modelName___EditViewModel: ViewModelProtocol {
    /// Services
    @Injected(\.___VARIABLE_modelVariableName___StorageService) var ___VARIABLE_modelVariableName___StorageService: ___VARIABLE_modelName___StorageService

    func onAppear() async {
        if await state.source != nil {
            await fetchData()
        }
    }

    func onFocusField(_ field: ___VARIABLE_modelName___EditViewState.FocusField?) async {
        await state.update { $0.focusedField = field }
    }

    func onNameChanged(_ name: String) async {
        await updateFormValidation()
    }

    func onNoteChanged(_ note: String) async {
        await updateFormValidation()
    }

    func onUrlChanged(_ url: URL?) async {
        await updateFormValidation()
    }

    func updateFormValidation() async {
        await state.update { viewState in
            viewState.isEmptyForm = viewState.name.isEmpty && viewState.note.isEmpty
            viewState.isValidForm = !viewState.name.isEmpty
        }
        await Log.debug("Form validation changed - valid: \(state.isValidForm)")
    }

    func onTapSave() async {
        guard await !state.isEmptyForm else {
            Log.error("Cannot save ___VARIABLE_modelVariableName___, form is empty")
            return
        }
        await state.update { $0.isSaving = true }

        let ___VARIABLE_modelVariableName___ = await state.source == nil ? create___VARIABLE_modelName___() : update___VARIABLE_modelName___()

        guard let ___VARIABLE_modelVariableName___ else {
            await state.update { viewState in
                viewState.isSaving = false
                viewState.hud = .destructive("Failed to save ___VARIABLE_modelVariableName___")
            }
            return
        }

        await state.update { viewState in
            viewState.hud = .success
            viewState.isSaving = false
            viewState.isDismissed = true
        }
        output?.onSave?(___VARIABLE_modelVariableName___)
    }
}

// MARK: - Data Fetching

public extension ___VARIABLE_modelName___EditViewModel {
    func fetchData() async {
        let result = await fetch___VARIABLE_modelName___Internal()
        switch result {
        case let .success(___VARIABLE_modelVariableName___):
            await state.update { viewState in
                viewState.___VARIABLE_modelVariableName___State = .result(___VARIABLE_modelVariableName___)
                viewState.setFields(___VARIABLE_modelVariableName___: ___VARIABLE_modelVariableName___)
            }
        case let .failure(error):
            await state.update { $0.___VARIABLE_modelVariableName___State = .error(error) }
        }
    }

    func fetch___VARIABLE_modelName___() async -> Result<___VARIABLE_modelName___, Error> {
        await fetch___VARIABLE_modelName___Internal()
    }

    func create___VARIABLE_modelName___() async -> ___VARIABLE_modelName___? {
        let result = await ___VARIABLE_modelVariableName___StorageService.save(
            name: state.name,
            color: state.color,
            date: state.date ?? Date(),
            image: state.image?.jpegData(compressionQuality: 0.5),
            note: state.note.isEmpty ? nil : state.note
        )
        switch result {
        case let .success(___VARIABLE_modelVariableName___):
            return ___VARIABLE_modelVariableName___
        case let .failure(error):
            Log.error("Failed to create ___VARIABLE_modelName___:", error: error)
            return nil
        }
    }

    func update___VARIABLE_modelName___() async -> ___VARIABLE_modelName___? {
        guard let ___VARIABLE_modelVariableName___ = await state.___VARIABLE_modelVariableName___State.result else {
            Log.error("Cannot update ___VARIABLE_modelName___ - no ___VARIABLE_modelVariableName___ loaded")
            return nil
        }
        await ___VARIABLE_modelVariableName___StorageService.update(
            ___VARIABLE_modelVariableName___,
            name: state.name,
            color: state.color,
            date: state.date ?? Date(),
            image: state.image?.jpegData(compressionQuality: 0.5),
            note: state.note.isEmpty ? nil : state.note
        )
        return ___VARIABLE_modelVariableName___
    }

    private func fetch___VARIABLE_modelName___Internal() async -> Result<___VARIABLE_modelName___, Error> {
        await ___VARIABLE_modelVariableName___StorageService.fetch(by: state.___VARIABLE_modelVariableName___Id)
    }
}
