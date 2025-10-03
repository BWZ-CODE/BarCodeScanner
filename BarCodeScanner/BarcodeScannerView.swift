//
//  ContentView.swift
//  BarCodeScanner
//
//  Created by Miguel Angel Bohorquez on 30/09/25.
//

import SwiftUI

struct BarcodeScannerView: View {
    
    
    @State private var scannedCode = ""
    
    
    
    var body: some View {
        NavigationStack{
            VStack{
                ScannerView(scannedCode: $scannedCode)
                    .frame(maxWidth: 300,minHeight: 20 ,maxHeight: 250)
                    .cornerRadius(20)
                Label("", systemImage: scannedCode.isEmpty ? "barcode.viewfinder" : "barcode")
                    .contentTransition(.symbolEffect(.replace))
                    .font(.title2)
                    .fontDesign(.rounded)
                    .fontWeight(.bold)
                    .padding()
                Text(scannedCode.isEmpty ? "No Code Found" : scannedCode)
                    .font(.largeTitle)
                    .fontDesign(.rounded)
                    .fontWeight(.light)
                    .foregroundStyle(scannedCode.isEmpty ? .red : .green)
                
            }
            .navigationTitle("Barcode Scanner")
        }
    }
}

#Preview {
    BarcodeScannerView()
}
