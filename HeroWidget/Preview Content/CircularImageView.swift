//
//  CircularImageView.swift
//  HeroWidget
//
//  Created by Nigar Bozbaş on 18.03.2026.
//

import SwiftUI

struct CircularImageView: View {
    
    var image : Image
    
    var body: some View {
        image.resizable()
            .aspectRatio(contentMode: .fit)
            .clipShape(Circle()).overlay(Circle().stroke(Color.black,lineWidth: 7)).shadow(radius: 12)
    }
}

#Preview {
    CircularImageView(image: Image("superman"))
}
