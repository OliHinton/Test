Contacts

A modern, native iOS contacts app built with SwiftUI and SwiftData, designed around the MVVM architecture and Swift's structured concurrency model. It's backed by a thorough test suite focused on stability and reliability.

Features

Browse contacts in a fast, searchable list

Create, edit and delete contacts with input validation

Search and filter results that update as you type

Persistent local storage with SwiftData

Responsive UI. Data work runs off the main thread with async/await

Accessible by default. Supports Dynamic Type, VoiceOver and Dark Mode

Architecture

The app follows Model–View–ViewModel (MVVM), which keeps each layer separate so the code is easier to test and maintain.

Layers

Model. SwiftData @Model classes, such as SavedContact and FavouriteUser, define the persisted data.


View. SwiftUI views stay lightweight and declarative. They render state and forward user intents to the ViewModel, with no business logic.
ViewModel. @Observable, @MainActor classes hold the UI state, validate input and coordinate async work.

Service / Repository. This layer wraps SwiftData behind a protocol, so ViewModels can be tested with mocks or an in-memory store.
