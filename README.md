# #router
### Navigation for [Reactor](https://github.com/plajdo/refactor) made as simple as it can get.

## Installation
Use Swift Package Manager (SPM) to add this package as a dependency. Use the following URL:

```
https://github.com/plajdo/router.git
```

## Usage

1. <details><summary>Declare your navigation root</summary>
  
   ```swift
   @NavigationRoot struct AppSceneRouter: View { ... }

   @main struct MyApp: App {
       var body: some Scene {
           WindowGroup {
               AppSceneRouter()
           }
       }
   }
   ```

   Use the `@NavigationRoot` macro.
   </details>

2. <details><summary>Set up the app context/tabs</summary> 
  
   ```swift
   // in AppSceneRouterModel
   @Navigable enum Destination: Tabs {
       static var initialDestination: AppSceneRouterModel.Destination {
           return .landing
       }

       case landing
       case dashboard
       case onboarding
   }
   ```

   Declare the app context as destinations which conform to `Tabs` protocol. This ensures that each tab/app context has its own, unrelated, navigation tree.
   Important: Do NOT use `Tabs` protocol for regular navigation later.
   </details>

3. <details><summary>Switch context by current destination</summary>
  
   ```swift
   @ViewModel private var viewModel = AppSceneRouterModel()

   var body: some View {
       VStack(spacing: 0) {
           switch viewModel.destination {
           case .landing:
               NavigationStack {
                   LandingView()
               }
               .transition(.opacity)

           case .dashboard:
               NavigationStack {
                   DashboardView()
               }
               .transition(.opacity)

           case .onboarding:
               NavigationStack {
                   OnboardingView()
               }
               .transition(.opacity)

           default:
               Text(String(describing: viewModel.destination))
           }
       }
       .animation(.smooth, value: viewModel.destination)
   }   
   ```
   
   In this stage, your app should be able to start properly and show `LandingView` in a `NavigationStack`.
   </details>

4. <details><summary>Add navigation to screens</summary>

   ```swift
   @Navigable enum Destination {
       case login
       case descriptionText(String)
   }
   ```

   ```swift
   var body: some View {
       content
           .navigationDestination(isPresented: $viewModel.destination.login) {
               LoginView()
           }
           .sheet(item: $viewModel.destination.infoDialog) { descriptionText in
               InfoDialogView(text: descriptionText)
           }
   }
   ```
   
   Use native modifiers from SwiftUI or 3rd party component libraries. Any modifier which takes `Binding<Bool>` or `Binding<Item>` should work.
   </details>

5. <details><summary>Navigate!</summary>

   ```swift
   // from view
   viewModel.send(destination: .login)
   viewModel.send(destination: .infoDialog("Hello, world!"))
   viewModel.send(destination: nil) // return back
   
   // from anywhere in the app
   #router.route(AppSceneRouterModel.self, .dashboard)
   #router.pop()
   ```
   
   Set the destination and watch SwiftUI do the rest!
   </details>

## Side effects
```swift        
func reduce(state: inout State, event: Event) {
    switch event.kind {
    case .destination(.login):
        print("User is logging in!")
    
    default:
        break
    }
}
```

Handle side effects as part of `reduce` in Reactor.
