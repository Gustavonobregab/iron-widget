//
//  IronWidgetBundle.swift
//  IronWidget
//
//  Created by Gustavo Da Nóbrega Brandão on 23/08/25.
//

import WidgetKit
import SwiftUI

@main
struct IronWidgetBundle: WidgetBundle {
    var body: some Widget {
        IronWidget()
        IronWidgetControl()
        IronWidgetLiveActivity()
    }
}
