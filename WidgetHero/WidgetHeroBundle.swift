//
//  WidgetHeroBundle.swift
//  WidgetHero
//
//  Created by Nigar Bozbaş on 18.03.2026.
//

import WidgetKit
import SwiftUI

@main
struct WidgetHeroBundle: WidgetBundle {
    var body: some Widget {
        WidgetHero()
        WidgetHeroControl()
        WidgetHeroLiveActivity()
    }
}
