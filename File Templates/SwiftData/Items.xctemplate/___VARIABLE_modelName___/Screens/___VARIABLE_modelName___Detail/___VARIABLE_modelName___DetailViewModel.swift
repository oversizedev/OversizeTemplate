// ___FILEHEADER___

import ___VARIABLE_modelPackage___
import FactoryKit
import OversizeCore
import OversizeKit
import OversizeArchitecture
import OversizeUI
import SwiftUI

@ViewModel(module: ___VARIABLE_modelName___Detail.self)
public actor ___VARIABLE_modelName___DetailViewModel: ViewModelProtocol {
    /// Services
    @Injected(\.___VARIABLE_modelVariableName___StorageService) var ___VARIABLE_modelVariableName___StorageService: ___VARIABLE_modelName___StorageService

    func onAppear() async {
        if await state.___VARIABLE_modelVariableName___State.result == nil {
            await fetchData()
        } else {
            await incrementViewCount()
        }
    }

    func onRefresh() async {
        await fetchData()
    }

    func onTapEdit___VARIABLE_modelName___() async {
        guard let ___VARIABLE_modelVariableName___ = await state.___VARIABLE_modelVariableName___State.result else { return }
        await state.update { viewState in
            viewState.destination = .___VARIABLE_modelVariableName___Edit(___VARIABLE_modelVariableName___, onSave: Callback { _ in
                Task {
                    Log.info("___VARIABLE_modelName___ edit completed")
                    await self.fetchData()
                }
            })
        }
    }

    func onTapDelete___VARIABLE_modelName___() async {
        guard let ___VARIABLE_modelVariableName___ = await state.___VARIABLE_modelVariableName___State.result else { return }
        await state.update { viewState in
            viewState.alert = .delete {
                Task {
                    Log.debug("Attempting to delete ___VARIABLE_modelName___: \(___VARIABLE_modelVariableName___.name)")
                    let result = await self.___VARIABLE_modelVariableName___StorageService.delete(___VARIABLE_modelVariableName___)
                    switch result {
                    case .success:
                        Log.info("___VARIABLE_modelName___ deleted")
                        await self.onDeleteSuccess()
                    case let .failure(error):
                        Log.error("Failed to delete ___VARIABLE_modelName___: \(___VARIABLE_modelVariableName___.name)", error: error)
                        await self.onDeleteFailure(error)
                    }
                }
            }
        }
    }

    private func onDeleteSuccess() async {
        await state.update { viewState in
            viewState.hud = .delete
            viewState.isDismissed = true
        }
    }

    private func onDeleteFailure(_ error: Error) async {
        await state.update { $0.alert = .error(error) }
    }

    func onToggleFavorite() async {
        guard let ___VARIABLE_modelVariableName___ = await state.___VARIABLE_modelVariableName___State.result else {
            Log.warning("Cannot toggle favorite - no ___VARIABLE_modelName___ loaded")
            return
        }
        let wasFavorite = ___VARIABLE_modelVariableName___.isFavorite

        let result = await ___VARIABLE_modelVariableName___StorageService.toggleFavorite(___VARIABLE_modelVariableName___)
        switch result {
        case .success:
            await state.update { $0.hud = wasFavorite ? .unfavorite() : .favorite() }
            await fetchData()
        case let .failure(error):
            await state.update { $0.alert = .error(error) }
        }
    }

    func onToggleArchive() async {
        guard let ___VARIABLE_modelVariableName___ = await state.___VARIABLE_modelVariableName___State.result else {
            Log.warning("Cannot toggle archive - no ___VARIABLE_modelName___ loaded")
            return
        }
        let wasArchived = ___VARIABLE_modelVariableName___.isArchive

        let result = await ___VARIABLE_modelVariableName___StorageService.toggleArchive(___VARIABLE_modelVariableName___)
        switch result {
        case .success:
            await state.update { viewState in
                viewState.hud = wasArchived ? .unarchive() : .archive()
                viewState.isDismissed = true
            }
        case let .failure(error):
            await state.update { $0.alert = .error(error) }
        }
    }

    private func incrementViewCount() async {
        guard let ___VARIABLE_modelVariableName___ = await state.___VARIABLE_modelVariableName___State.result else { return }
        _ = await ___VARIABLE_modelVariableName___StorageService.incrementViewCount(___VARIABLE_modelVariableName___)
    }
}

public extension ___VARIABLE_modelName___DetailViewModel {
    private func fetchData() async {
        await fetch___VARIABLE_modelName___()
    }
}

private extension ___VARIABLE_modelName___DetailViewModel {
    func fetch___VARIABLE_modelName___() async {
        let result = await ___VARIABLE_modelVariableName___StorageService.fetch(by: state.___VARIABLE_modelVariableName___Id)
        switch result {
        case let .success(___VARIABLE_modelVariableName___):
            await state.update { $0.___VARIABLE_modelVariableName___State = .result(___VARIABLE_modelVariableName___) }
        case let .failure(error):
            await state.update { $0.___VARIABLE_modelVariableName___State = .error(error) }
        }
    }
}
