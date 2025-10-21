/*:
 ## CIS137 iOS/SWIFT Programming
 
 ## Homework 11
 
 Student: Esmira Babayeva
 
 Instructor: Hellen Pacheco
 
 21 October, 2025
 
 Holiday.swift

 */




import Foundation

struct Recipe: Identifiable, Decodable {
    let id = UUID()
    let title: String
    let details: String
}

struct Holiday: Identifiable, Decodable {
    let id = UUID()
    let name: String
    let image: String
    let about: String
    let recipes: [Recipe]
}

