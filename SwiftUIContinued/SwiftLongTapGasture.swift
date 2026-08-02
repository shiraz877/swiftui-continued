//
//  SwiftLongTapGasture.swift
//  SwiftUIContinued
//
//  Created by Shiraz on 02/08/26.
//

import SwiftUI

struct SwiftLongTapGasture: View {
    @State var isSuccess: Bool = false
    @State var isCompleted: Bool = false
   
    var body: some View {
        
        VStack{
            Rectangle()
                .fill(isSuccess ? .green : .gray)
                .frame(height: 55)
                .frame(maxWidth: .infinity)
                .background(.gray)
            
            HStack{
                Text("Button")
                    .padding()
                    .background(.gray)
                    .cornerRadius(10)
                    .onLongPressGesture(
                        minimumDuration: 1.0,
                        maximumDistance: 50,
                        pressing: { isPressing in
                            if isPressing {
                                withAnimation(.easeInOut(duration: 1.0)) {
                                    isCompleted = true
                                }
                            } else if !isSuccess {
                                withAnimation {
                                    isCompleted = false
                                }
                            }
                        },
                        perform: {
                            isSuccess = true
                        }
                    )
                
                Text("Reset")
                    .padding()
                    .background(.gray)
                    .cornerRadius(10)
            }
          
        }
        
//        Text(isTapped ? "Button pressed" : "not pressed")
//            .padding()
//            .background(isTapped ? .gray : .red)
//            .cornerRadius(10)
//            .onLongPressGesture{
//                isTapped.toggle()
//            }
    }
}

#Preview {
    SwiftLongTapGasture()
}
