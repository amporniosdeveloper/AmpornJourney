//
//  TransferableImageData.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//

import CoreTransferable
import UniformTypeIdentifiers

struct TransferableImageData: Transferable {
    let data: Data

    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(importedContentType: .image) { data in
            TransferableImageData(data: data)
        }
    }
}
