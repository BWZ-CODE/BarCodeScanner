//
//  ScannerVC.swift
//  BarCodeScanner
//
//  Created by Miguel Angel Bohorquez on 30/09/25.
//

import UIKit
import AVFoundation

enum cameraError: String {
    case invalidDeviceInput = "No se pudo acceder a la camara"
    case invalidScannedValue = "No se pudo escanear el codigo"
}


protocol ScannerVCDelegate: AnyObject {
    func didFind(barCode: String)
    func didSurface(error: cameraError)
}

final class ScannerVC: UIViewController {
    let captureSession = AVCaptureSession() // Este es el que captura lo que hay en la camara
    var previewLawyer : AVCaptureVideoPreviewLayer? // Es como el preview, como lo que ve la camara
    weak var scannerDelegate : ScannerVCDelegate?
    
    init(scannerDelegate : ScannerVCDelegate){
        super.init(nibName: nil, bundle: nil)
        self.scannerDelegate = scannerDelegate
       
    }
    required init?(coder: NSCoder) {
        fatalError("Init(coder:) has not been implemented")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCaptureSession()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        guard let previewLawyer = previewLawyer else {
            scannerDelegate?.didSurface(error: .invalidDeviceInput)
            return }
        
        previewLawyer.frame = view.bounds
    }
    
    
    private func setupCaptureSession(){
        guard let videoCaptureDevice = AVCaptureDevice.default(for: .video) else{
            scannerDelegate?.didSurface(error: .invalidDeviceInput)
            return
        }
        let videoInput: AVCaptureDeviceInput
        
        do{
            try videoInput = AVCaptureDeviceInput(device: videoCaptureDevice)
        } catch {
            scannerDelegate?.didSurface(error: .invalidDeviceInput)
            return
        }
        
        if captureSession.canAddInput(videoInput){
            captureSession.addInput(videoInput)
        }else {
            scannerDelegate?.didSurface(error: .invalidScannedValue)
            return
        }
        
        let metadataOutput = AVCaptureMetadataOutput()
        
        if captureSession.canAddOutput(metadataOutput){
            captureSession.addOutput(metadataOutput)
            
            metadataOutput.setMetadataObjectsDelegate(self, queue: DispatchQueue.main)
            metadataOutput.metadataObjectTypes = [.ean8, .ean13] // Estos ean8 y 13 son como los codigos para codigo de barras
        }else{
            return
        }
        
        previewLawyer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLawyer!.videoGravity = .resizeAspectFill
        view.layer.addSublayer(previewLawyer!)
        
        captureSession.startRunning()
        
    }
}

extension ScannerVC : AVCaptureMetadataOutputObjectsDelegate {
    func metadataOutput(_ output: AVCaptureMetadataOutput, didOutput metadataObjects: [AVMetadataObject], from connection: AVCaptureConnection) {
        guard let object = metadataObjects.first as? AVMetadataMachineReadableCodeObject else {
            scannerDelegate?.didSurface(error: .invalidScannedValue)
            return }
        guard let machineReadableCodeObject = object as? AVMetadataMachineReadableCodeObject else {
            scannerDelegate?.didSurface(error: .invalidDeviceInput)
            return }
        guard let barcode = machineReadableCodeObject.stringValue else {
            scannerDelegate?.didSurface(error: .invalidDeviceInput)
            return }
        
        
        captureSession.stopRunning()
        scannerDelegate?.didFind(barCode: barcode)
    }
}
