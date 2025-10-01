//
//  ContentView.swift
//  BarCodeScanner
//
//  Created by Miguel Angel Bohorquez on 30/09/25.
//

import SwiftUI

struct BarcodeScannerView: View {
    var body: some View {
        NavigationStack{
            VStack{
                Rectangle()
                    .frame(maxWidth: 300,minHeight: 20 ,maxHeight: 250)
                    .cornerRadius(20)
                Label("", systemImage: "barcode")
                    .contentTransition(.symbolEffect(.replace))
                    .font(.title2)
                    .fontDesign(.rounded)
                    .fontWeight(.bold)
                    .padding()
                Text("Not yet scanned")
                    .font(.largeTitle)
                    .fontDesign(.rounded)
                    .fontWeight(.light)
                    .foregroundStyle(.green)
                
            }
            .navigationTitle("Barcode Scanner")
        }
    }
}

#Preview {
    BarcodeScannerView()
}
