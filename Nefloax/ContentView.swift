//
//  ContentView.swift
//  Nefloax
//
//  Created by Chad on 5/7/25.
//

import SwiftUI
import WebKit

struct WebView: NSViewRepresentable {
    let url: URL

    func makeNSView(context: Context) -> some NSView {
        let webview = WKWebView()
        let request = URLRequest(url: url)
        webview.load(request)
        return webview
    }

    func updateNSView(_ nsView: NSViewType, context: Context) {
        //
    }
}

struct ContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://www.netflix.com")!)
            .frame(minWidth: 400, minHeight: 225)
            .modifier(AlwaysOnTopWindowModifier())
    }
}

#Preview {
    ContentView()
}


struct AlwaysOnTopWindowModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(WindowAccessor()) // NSWindow에 접근
    }

    private struct WindowAccessor: NSViewRepresentable {
        func makeNSView(context: Context) -> NSView {
            let view = NSView()
            DispatchQueue.main.async {
                if let window = view.window {
                    window.level = .floating    // 항상 위에 표시
                    window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
                }
            }
            return view
        }

        func updateNSView(_ nsView: NSView, context: Context) {}
    }
}
