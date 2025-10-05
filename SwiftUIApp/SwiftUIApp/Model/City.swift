//
//  File.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 15/09/25.
//

import Foundation

struct City: Decodable {
    var cityId: Int
    var name: String
    var landmarks: [Landmark]
}

/*
 "landmarkId": 15,
 "name": "Gateway of India",
 "photo":"goi",
 "description":"The Gateway of India is an arch-monument built in the early twentieth century in the city of Mumbai, in the Indian state of Maharashtra. It was erected to commemorate the landing in December 1911 at Apollo Bunder, Mumbai (then Bombay) of King-Emperor George V and Queen-Empress Mary, the first British monarch to visit India."
 */
struct Landmark: Decodable {
    var landmarkId: Int
    var name: String
    var photo: String
    var description: String
}
