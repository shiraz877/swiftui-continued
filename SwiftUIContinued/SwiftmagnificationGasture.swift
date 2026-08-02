//
//  SwiftmagnificationGasture.swift
//  SwiftUIContinued
//
//  Created by Shiraz on 02/08/26.
//

import SwiftUI

struct SwiftmagnificationGasture: View {
    @State var currentValue: CGFloat = 0
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .padding()
            .background(.red)
            .scaleEffect(1+currentValue)
            .gesture(
                MagnificationGesture()
                    .onChanged{ value in
                            currentValue = value - 1
                    }
            )
    }
}

#Preview {
    SwiftmagnificationGasture()
}
