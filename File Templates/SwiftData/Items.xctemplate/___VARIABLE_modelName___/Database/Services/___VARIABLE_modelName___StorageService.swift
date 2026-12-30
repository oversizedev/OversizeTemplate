// ___FILEHEADER___

import OversizeCore
import SwiftData
import SwiftUI

public actor ___VARIABLE_modelName___StorageService: ModelActor {
    public let modelContainer: ModelContainer
    public let modelExecutor: any ModelExecutor
    let context: ModelContext

    public init(modelContainer: ModelContainer) {
        self.modelContainer = modelContainer
        context = ModelContext(modelContainer)
        modelExecutor = DefaultSerialModelExecutor(modelContext: context)
    }

    // MARK: - Save Operations

    public func save(
        name: String,
        color: Color,
        date: Date = Date(),
        image: Data? = nil,
        note: String? = nil,
    ) -> Result<___VARIABLE_modelName___, Error> {
        Log.debug("Attempting to save new ___VARIABLE_modelName___: '\(name)'")
        let startTime = CFAbsoluteTimeGetCurrent()

        let ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___ = .init(
            name: name,
            color: color,
            date: date,
            image: image,
            note: note,
        )

        do {
            context.insert(___VARIABLE_modelVariableName___)
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully saved ___VARIABLE_modelName___: '\(name)' in \(String(format: "%.3f", duration))s")
            return .success(___VARIABLE_modelVariableName___)
        } catch {
            Log.error("Save ___VARIABLE_modelName___:", error: error)
            return .failure(PersistenceError.saveFailed)
        }
    }

    public func save(_ ___VARIABLE_modelPluralVariableName___: [___VARIABLE_modelName___]) -> Result<Void, Error> {
        Log.debug("Attempting to save \(___VARIABLE_modelPluralVariableName___.count) ___VARIABLE_modelName___s")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            for ___VARIABLE_modelVariableName___ in ___VARIABLE_modelPluralVariableName___ {
                context.insert(___VARIABLE_modelVariableName___)
            }
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully saved \(___VARIABLE_modelPluralVariableName___.count) ___VARIABLE_modelName___s in \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Save multiple ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.batchOperationFailed)
        }
    }

    // MARK: - Private Helper Methods

    private func makeSortDescriptor(
        sortType: ___VARIABLE_modelName___SortType,
        sortOrder: ___VARIABLE_modelName___SortOrder,
    ) -> SortDescriptor<___VARIABLE_modelName___> {
        let swiftDataOrder: SortOrder = sortOrder == .ascending ? .forward : .reverse
        return switch sortType {
        case .name:
            SortDescriptor(\___VARIABLE_modelName___.name, order: swiftDataOrder)
        case .date:
            SortDescriptor(\___VARIABLE_modelName___.date, order: swiftDataOrder)
        case .popularity:
            SortDescriptor(\___VARIABLE_modelName___.viewCount, order: swiftDataOrder)
        }
    }

    // MARK: - Fetch Operations

    public func fetchAll(includeArchived: Bool = false) -> Result<[___VARIABLE_modelName___], Error> {
        Log.debug("Fetching all ___VARIABLE_modelName___s (includeArchived: \(includeArchived))")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            let descriptor = if includeArchived {
                FetchDescriptor<___VARIABLE_modelName___>(
                    sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
                )
            } else {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { !$0.isArchive },
                    sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
                )
            }
            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully fetched \(___VARIABLE_modelPluralVariableName___.count) ___VARIABLE_modelName___s in \(String(format: "%.3f", duration))s")
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch all ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetchAllSorted(
        sortType: ___VARIABLE_modelName___SortType,
        sortOrder: ___VARIABLE_modelName___SortOrder,
        includeArchived: Bool = false,
    ) -> Result<[___VARIABLE_modelName___], Error> {
        Log.debug("Fetching sorted ___VARIABLE_modelName___s (sort: \(sortType)/\(sortOrder), includeArchived: \(includeArchived))")

        do {
            let sortDescriptor = sortType.sortDescriptor(order: sortOrder)

            let descriptor = if includeArchived {
                FetchDescriptor<___VARIABLE_modelName___>(
                    sortBy: [sortDescriptor]
                )
            } else {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { !$0.isArchive },
                    sortBy: [sortDescriptor]
                )
            }

            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            Log.info("Successfully fetched \(___VARIABLE_modelPluralVariableName___.count) sorted ___VARIABLE_modelName___s")
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch sorted ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetch(by id: UUID) -> Result<___VARIABLE_modelName___, Error> {
        Log.debug("Fetching ___VARIABLE_modelName___ by ID: \(id)")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { $0.id == id }
            )
            guard let ___VARIABLE_modelVariableName___ = try context.fetch(descriptor).first else {
                Log.error("___VARIABLE_modelName___ not found with id: \(id)")
                return .failure(PersistenceError.itemNotFound)
            }
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully fetched ___VARIABLE_modelName___ '\(___VARIABLE_modelVariableName___.name)' in \(String(format: "%.3f", duration))s")
            return .success(___VARIABLE_modelVariableName___)
        } catch {
            Log.error("Fetch ___VARIABLE_modelName___ by id:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetch(from: Date, to: Date, includeArchived: Bool = false) -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                    if includeArchived {
                        ___VARIABLE_modelVariableName___.date >= from && ___VARIABLE_modelVariableName___.date <= to
                    } else {
                        ___VARIABLE_modelVariableName___.date >= from && ___VARIABLE_modelVariableName___.date <= to && !___VARIABLE_modelVariableName___.isArchive
                    }
                },
                sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
            )
            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch ___VARIABLE_modelName___s by date range:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetch(for date: Date, includeArchived: Bool = false) -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let calendar = Calendar.current
            let startOfDay = calendar.startOfDay(for: date)
            guard let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) else {
                Log.error("Failed to calculate endOfDay for date: \(date)")
                return .failure(PersistenceError.invalidPredicate)
            }

            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                    if includeArchived {
                        ___VARIABLE_modelVariableName___.date >= startOfDay && ___VARIABLE_modelVariableName___.date < endOfDay
                    } else {
                        ___VARIABLE_modelVariableName___.date >= startOfDay && ___VARIABLE_modelVariableName___.date < endOfDay && !___VARIABLE_modelVariableName___.isArchive
                    }
                },
                sortBy: [SortDescriptor(\___VARIABLE_modelName___.date)]
            )

            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)

        } catch {
            Log.error("Fetch ___VARIABLE_modelName___s for date:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetchFavorites() -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                    ___VARIABLE_modelVariableName___.isFavorite && !___VARIABLE_modelVariableName___.isArchive
                },
                sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
            )
            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch favorite ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetchArchived() -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { $0.isArchive },
                sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
            )
            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch archived ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetchArchivedSorted(
        sortType: ___VARIABLE_modelName___SortType,
        sortOrder: ___VARIABLE_modelName___SortOrder,
    ) -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let sortDescriptor = sortType.sortDescriptor(order: sortOrder)
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { $0.isArchive },
                sortBy: [sortDescriptor]
            )
            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch sorted archived ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func fetchFavoritesSorted(
        sortType: ___VARIABLE_modelName___SortType,
        sortOrder: ___VARIABLE_modelName___SortOrder,
    ) -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let sortDescriptor = sortType.sortDescriptor(order: sortOrder)
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                    ___VARIABLE_modelVariableName___.isFavorite && !___VARIABLE_modelVariableName___.isArchive
                },
                sortBy: [sortDescriptor]
            )
            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Fetch sorted favorite ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    // MARK: - Search

    public func search(query: String, includeArchived: Bool = false) -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let descriptor = if includeArchived {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                        ___VARIABLE_modelVariableName___.name.localizedStandardContains(query) ||
                            (___VARIABLE_modelVariableName___.note?.localizedStandardContains(query) == true)
                    },
                    sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
                )
            } else {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                        (___VARIABLE_modelVariableName___.name.localizedStandardContains(query) ||
                            (___VARIABLE_modelVariableName___.note?.localizedStandardContains(query) == true)) &&
                            !___VARIABLE_modelVariableName___.isArchive
                    },
                    sortBy: [SortDescriptor(\___VARIABLE_modelName___.date, order: .reverse)]
                )
            }

            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Search ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func searchSorted(
        query: String,
        sortType: ___VARIABLE_modelName___SortType,
        sortOrder: ___VARIABLE_modelName___SortOrder,
        includeArchived: Bool = false,
    ) -> Result<[___VARIABLE_modelName___], Error> {
        do {
            let sortDescriptor = sortType.sortDescriptor(order: sortOrder)

            let descriptor = if includeArchived {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                        ___VARIABLE_modelVariableName___.name.localizedStandardContains(query) ||
                            (___VARIABLE_modelVariableName___.note?.localizedStandardContains(query) == true)
                    },
                    sortBy: [sortDescriptor]
                )
            } else {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { ___VARIABLE_modelVariableName___ in
                        (___VARIABLE_modelVariableName___.name.localizedStandardContains(query) ||
                            (___VARIABLE_modelVariableName___.note?.localizedStandardContains(query) == true)) &&
                            !___VARIABLE_modelVariableName___.isArchive
                    },
                    sortBy: [sortDescriptor]
                )
            }

            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            return .success(___VARIABLE_modelPluralVariableName___)
        } catch {
            Log.error("Search sorted ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    // MARK: - Count Operations

    public func count(includeArchived: Bool = false) -> Result<Int, Error> {
        do {
            let descriptor = if includeArchived {
                FetchDescriptor<___VARIABLE_modelName___>()
            } else {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { !$0.isArchive }
                )
            }
            let count = try context.fetchCount(descriptor)
            return .success(count)
        } catch {
            Log.error("Count ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    public func countFavorites() -> Result<Int, Error> {
        do {
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { $0.isFavorite && !$0.isArchive }
            )
            let count = try context.fetchCount(descriptor)
            return .success(count)
        } catch {
            Log.error("Count favorite ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.fetchFailed)
        }
    }

    // MARK: - Update Operations

    public func update(
        _ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___,
        name: String? = nil,
        color: Color? = nil,
        date: Date? = nil,
        image: Data? = nil,
        note: String? = nil,
        isFavorite: Bool? = nil,
        isArchive: Bool? = nil,
    ) {
        Log.debug("Updating ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)'")

        if let name {
            ___VARIABLE_modelVariableName___.name = name
        }
        if let color {
            ___VARIABLE_modelVariableName___.colorData = .init(color: color)
        }
        if let date {
            ___VARIABLE_modelVariableName___.date = date
        }
        if let image {
            ___VARIABLE_modelVariableName___.imageData = image
        }
        if let note {
            ___VARIABLE_modelVariableName___.note = note
        }
        if let isFavorite {
            ___VARIABLE_modelVariableName___.isFavorite = isFavorite
        }
        if let isArchive {
            ___VARIABLE_modelVariableName___.isArchive = isArchive
        }
    }

    public func toggleFavorite(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) -> Result<Void, Error> {
        Log.debug("Toggling favorite for ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' (current: \(___VARIABLE_modelVariableName___.isFavorite))")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            ___VARIABLE_modelVariableName___.isFavorite.toggle()
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully toggled favorite for ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' in \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Toggle favorite for ___VARIABLE_modelName___:", error: error)
            return .failure(PersistenceError.saveFailed)
        }
    }

    public func toggleArchive(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) -> Result<Void, Error> {
        Log.debug("Toggling archive for ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' (current: \(___VARIABLE_modelVariableName___.isArchive))")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            ___VARIABLE_modelVariableName___.isArchive.toggle()
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully toggled archive for ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' in \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Toggle archive for ___VARIABLE_modelName___:", error: error)
            return .failure(PersistenceError.saveFailed)
        }
    }

    public func incrementViewCount(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) -> Result<Void, Error> {
        Log.debug("Incrementing view count for ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' (current: \(___VARIABLE_modelVariableName___.viewCount))")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            ___VARIABLE_modelVariableName___.viewCount += 1
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.debug("Successfully incremented view count for ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' in \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Increment view count for ___VARIABLE_modelName___:", error: error)
            return .failure(PersistenceError.saveFailed)
        }
    }

    public func archive(_ ___VARIABLE_modelPluralVariableName___: [___VARIABLE_modelName___]) -> Result<Void, Error> {
        do {
            for ___VARIABLE_modelVariableName___ in ___VARIABLE_modelPluralVariableName___ {
                ___VARIABLE_modelVariableName___.isArchive = true
            }
            try context.save()
            return .success(())
        } catch {
            Log.error("Archive ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.batchOperationFailed)
        }
    }

    public func unarchive(_ ___VARIABLE_modelPluralVariableName___: [___VARIABLE_modelName___]) -> Result<Void, Error> {
        do {
            for ___VARIABLE_modelVariableName___ in ___VARIABLE_modelPluralVariableName___ {
                ___VARIABLE_modelVariableName___.isArchive = false
            }
            try context.save()
            return .success(())
        } catch {
            Log.error("Unarchive ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.batchOperationFailed)
        }
    }

    // MARK: - Delete Operations

    public func delete(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) -> Result<Void, Error> {
        Log.debug("Attempting to delete ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)'")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            context.delete(___VARIABLE_modelVariableName___)
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("___VARIABLE_modelName___ '\(___VARIABLE_modelVariableName___.name)' deleted successfully")
            Log.debug("Deletion of ___VARIABLE_modelName___ '\(___VARIABLE_modelVariableName___.name)' took \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Delete ___VARIABLE_modelName___:", error: error)
            return .failure(PersistenceError.deleteFailed)
        }
    }

    public func delete(_ ___VARIABLE_modelPluralVariableName___: [___VARIABLE_modelName___]) -> Result<Void, Error> {
        Log.debug("Attempting to delete \(___VARIABLE_modelPluralVariableName___.count) ___VARIABLE_modelName___s")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            for ___VARIABLE_modelVariableName___ in ___VARIABLE_modelPluralVariableName___ {
                context.delete(___VARIABLE_modelVariableName___)
            }
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("\(___VARIABLE_modelPluralVariableName___.count) ___VARIABLE_modelName___s deleted successfully in \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Delete multiple ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.batchOperationFailed)
        }
    }

    public func deleteAll(includeArchived: Bool = true) -> Result<Void, Error> {
        Log.debug("Attempting to delete all ___VARIABLE_modelName___s (includeArchived: \(includeArchived))")
        let startTime = CFAbsoluteTimeGetCurrent()

        do {
            let descriptor = if includeArchived {
                FetchDescriptor<___VARIABLE_modelName___>()
            } else {
                FetchDescriptor<___VARIABLE_modelName___>(
                    predicate: #Predicate { !$0.isArchive }
                )
            }

            let ___VARIABLE_modelPluralVariableName___ = try context.fetch(descriptor)
            for ___VARIABLE_modelVariableName___ in ___VARIABLE_modelPluralVariableName___ {
                context.delete(___VARIABLE_modelVariableName___)
            }
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("All \(___VARIABLE_modelPluralVariableName___.count) ___VARIABLE_modelName___s deleted successfully in \(String(format: "%.3f", duration))s")
            return .success(())
        } catch {
            Log.error("Delete all ___VARIABLE_modelName___s:", error: error)
            return .failure(PersistenceError.batchOperationFailed)
        }
    }

    // MARK: - Validation

    public func exists(with id: UUID) -> Bool {
        do {
            let descriptor = FetchDescriptor<___VARIABLE_modelName___>(
                predicate: #Predicate { $0.id == id }
            )
            let count = try context.fetchCount(descriptor)
            return count > 0
        } catch {
            Log.error("Check if ___VARIABLE_modelName___ exists:", error: error)
            return false
        }
    }

    public func validate(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) -> Result<Void, Error> {
        guard !___VARIABLE_modelVariableName___.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return .failure(PersistenceError.validationFailed(reason: "Name cannot be empty"))
        }
        return .success(())
    }

    // MARK: - Duplicate Operations

    public func duplicate(_ ___VARIABLE_modelVariableName___: ___VARIABLE_modelName___) -> Result<___VARIABLE_modelName___, Error> {
        Log.debug("Attempting to duplicate ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)'")
        let startTime = CFAbsoluteTimeGetCurrent()

        let duplicatedProduct = ___VARIABLE_modelName___(
            name: "\(___VARIABLE_modelVariableName___.name) Copy",
            color: ___VARIABLE_modelVariableName___.color,
            date: Date(),
            image: ___VARIABLE_modelVariableName___.imageData,
            note: ___VARIABLE_modelVariableName___.note,
            isFavorite: false,
            isArchive: false,
            viewCount: 0,
        )

        do {
            context.insert(duplicatedProduct)
            try context.save()
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            Log.info("Successfully duplicated ___VARIABLE_modelName___: '\(___VARIABLE_modelVariableName___.name)' -> '\(duplicatedProduct.name)' in \(String(format: "%.3f", duration))s")
            return .success(duplicatedProduct)
        } catch {
            Log.error("Duplicate ___VARIABLE_modelName___:", error: error)
            return .failure(PersistenceError.saveFailed)
        }
    }
}
