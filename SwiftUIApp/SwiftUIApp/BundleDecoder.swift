//
//  BundleDecoder.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 15/09/25.
//

import Foundation

struct BundleDecoder {
    static func decodeLandMark() -> [City]{
        let landMarkJson = Bundle.main.path(forResource: "sample", ofType: "json")
        let data = try! Data(contentsOf: URL(fileURLWithPath: landMarkJson!), options: .alwaysMapped)
        return try! JSONDecoder().decode([City].self, from: data)
    }
}
