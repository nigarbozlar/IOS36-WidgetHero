//
//  WidgetHero.swift
//  WidgetHero
//
//  Created by Nigar Bozbaş on 18.03.2026.
//

import WidgetKit
import SwiftUI

struct Provider: AppIntentTimelineProvider {
    
    @AppStorage("hero", store: UserDefaults(suiteName: "group.com.bozbasnigar.HeroWidget"))
    var heroData : Data = Data()
    
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent(), hero: Superhero(image: "batman", name: "Batman", realName: "Bruce Wayne"))
    }

    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
       
        if let hero = try? JSONDecoder().decode(Superhero.self, from: heroData) {
                return SimpleEntry(
                    date: Date(),
                    configuration: ConfigurationAppIntent(),
                    hero: hero
                )
            }
        
            return SimpleEntry(
                date: Date(),
                configuration: ConfigurationAppIntent(),
                hero: Superhero(image: "batman", name: "Batman", realName: "Bruce Wayne")
            )
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        var entries: [SimpleEntry] = []

        if let hero = try? JSONDecoder().decode(Superhero.self, from: heroData) {
            let entry = SimpleEntry(date: Date(), configuration: ConfigurationAppIntent(), hero: hero)
            entries.append(entry)
        }

        return Timeline(entries: entries, policy: .never)
    }

//    func relevances() async -> WidgetRelevances<ConfigurationAppIntent> {
//        // Generate a list containing the contexts this widget is relevant in.
//    }
    
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let configuration: ConfigurationAppIntent
    let hero: Superhero
}

struct WidgetHeroEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        CircularImageView(image: Image(entry.hero.image))
    }
}
struct WidgetHero: Widget {
    
    let kind: String = "WidgetHero"
    var body: some WidgetConfiguration {
    
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            WidgetHeroEntryView(entry: entry)
        }
        .configurationDisplayName("Widget Hero")
        .description("Hero widget!!")
    }
}


