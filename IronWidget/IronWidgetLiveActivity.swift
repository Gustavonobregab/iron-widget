//
//  IronWidgetLiveActivity.swift
//  IronWidget
//
//  Created by Gustavo Da Nóbrega Brandão on 23/08/25.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct IronWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct IronWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: IronWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension IronWidgetAttributes {
    fileprivate static var preview: IronWidgetAttributes {
        IronWidgetAttributes(name: "World")
    }
}

extension IronWidgetAttributes.ContentState {
    fileprivate static var smiley: IronWidgetAttributes.ContentState {
        IronWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: IronWidgetAttributes.ContentState {
         IronWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: IronWidgetAttributes.preview) {
   IronWidgetLiveActivity()
} contentStates: {
    IronWidgetAttributes.ContentState.smiley
    IronWidgetAttributes.ContentState.starEyes
}
