//
//  ScannerView.swift
//  BarCodeScanner
//
//  Created by Miguel Angel Bohorquez on 1/10/25.
//

import SwiftUI

struct ScannerView: UIViewControllerRepresentable {
    @Binding var scannedCode: String
    
    func makeUIViewController(context: Context) -> ScannerVC {
        ScannerVC(scannerDelegate: context.coordinator)
    }
    
    func updateUIViewController(_ uiViewController: ScannerVC, context: Context) {
        
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(scannerView: self )
    }
    
    final class Coordinator: NSObject, ScannerVCDelegate {
        
        private var scannerView: ScannerView
        
        init(scannerView: ScannerView) {
            self.scannerView = scannerView
        }
        
        func didFind(barCode: String) {
            scannerView.scannedCode = barCode
        }
        
        func didSurface(error: cameraError) {
            print(error.rawValue)
        }
        
        
    }
    
    
}

#Preview {
    ScannerView(scannedCode: .constant("13123"))
}
