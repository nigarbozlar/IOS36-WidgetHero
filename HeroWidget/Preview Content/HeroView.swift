//
//  HeroView.swift
//  HeroWidget
//
//  Created by Nigar Bozbaş on 18.03.2026.
//

import SwiftUI

struct HeroView: View {
    let hero : Superhero
    
    var body: some View {
        
        HStack{
            CircularImageView(image: Image(hero.image)).frame(width: 100, height: 100, alignment: .center).padding()
            Spacer()
            VStack{
                Text(hero.name).font(.largeTitle).fontWeight(.bold).foregroundColor(.brown)
                
                Text(hero.realName).fontWeight(.bold).foregroundColor(.gray)
            }.padding()
            Spacer()
        }.frame(width: UIScreen.main.bounds.width,alignment: .center)
    }
}

#Preview {
    HeroView(hero: batman)
}
