# GossipStack iOS SDK

The official iOS SDK for [GossipStack](https://gossipstack.com) — Drop-in social feature SDKs for web and mobile applications.

GossipStack provides ready-to-use commenting [Echo](https://gossipstack.com/products/echo) and social feed [Chronicle](https://gossipstack.com/products/chronicle) SDKs, backed by a centralized dashboard for content moderation, engagement analytics, webhook integrations, and role-based team management.

## Prerequisites

- iOS 18.6 or later
- Xcode 27 or later
- Swift 5.9 or later
- CocoaPods (or Swift Package Manager)
- A GossipStack account with an active **Echo** or **Chronicle** subscription

> Don't have an account yet? Head over to dashboard.gossipstack.com, create your account,
set up a project, and subscribe to Echo (commenting) or Chronicle (social feed).
Your app-id and project-id will be available in the dashboard once your application is created.

## ⚙️ Installation

### CocoaPods

> **Deprecated:** CocoaPods Trunk became read-only on December 2nd, 2026 and no longer accepts new Podspecs. GossipStack versions **2.0.1 and later are not published to CocoaPods**. `2.0.0` remains the last version available via CocoaPods — use Swift Package Manager for any newer version.

### Swift Package Manager

In Xcode, go to **File → Add Package Dependencies…** and enter the repository URL:

```
https://github.com/gossipstack/gossipstack-ios
```

Select the latest version and add the `GossipStack` package to your target.

## 📱 Demo

 👉 See the [GossipStack iOS Demo App](https://github.com/gossipstack/gossipstack-ios-demo) for a complete integration example.

## 🚀 Quick Start — Echo (Commenting)

The demo app uses `GSKEchoView`, the drop-in commenting component from the **Echo** product. Here's the integration in a single SwiftUI view:

```swift
import SwiftUI
import GossipStack

struct ContentView: View {

    @State private var isEchoViewPresented = true


    var body: some View {
        GSKEchoView(
            appId: "__YOUR_APP_ID__",
            pageId: "__YOUR_PAGE_ID__",
            postId: 1234,  // Optional associated Chronicle post ID
            canonicalURL: "https://yourdomain.com/posts/your-web-link-to-post-id-123",
            isPresented: $isEchoViewPresented,
            presentFullScreen: true,
            template: .threaded
        )
    }
}
```

Replace `__YOUR_APP_ID__` and `__YOUR_PAGE_ID__` with the values from your [GossipStack dashboard](https://dashboard.gossipstack.com).

The `canonicalURL` parameter ties this comment section to a specific page on your website, enabling cross-platform comment sync between your web and mobile apps. See the [Canonical URL documentation](https://docs.gossipstack.com/echo-chronicle-installation-ios#canonical-url) for more details.

## 🚀 Quick Start — Chronicle (Social Feed)

`GSKChronicleView` is the drop-in social feed component from the **Chronicle** product. Embed it inside a `NavigationStack` to give users a scrollable feed where they can browse, create, and interact with posts.

A `GSKChronicleController` (owned by the parent view via `@StateObject`) drives programmatic actions on the feed — presenting the post composer, switching the data source, or changing the sort order.

```swift
import SwiftUI
import GossipStack

struct FeedView: View {

    @StateObject private var controller = GSKChronicleController()
    @State private var navigationPath = NavigationPath()

    var body: some View {
        NavigationStack(path: $navigationPath) {
            GSKChronicleView(
                appId: "__YOUR_APP_ID__",
                canonicalURL: "https://yourdomain.com/feed",  // Go to Canonical URL documentation
                controller: self.controller
            )
            .onThreadSelected { postId in
                // Navigate to the post detail view
            }
            .onAvatarTapped { user in
                // Navigate to the user's profile
            }
        }
    }
}
```

Replace `__YOUR_APP_ID__` with the value from your [GossipStack dashboard](https://dashboard.gossipstack.com).

The `canonicalURL` parameter ties this feed to a specific page on your website, enabling cross-platform sync between your web and mobile apps.

## Documentation

For the full iOS integration guide, theming, localization, and advanced configuration, visit the official documentation:

**[Echo and Chronicle iOS SDK Documentation →](https://docs.gossipstack.com/echo-chronicle-installation-ios)**

## License

Use of this software is governed by the GossipStack Terms of Service available at [license terms](https://gossipstack.com/terms).
