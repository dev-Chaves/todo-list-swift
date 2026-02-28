//
//  Item.swift
//  todo-list-swiftui
//
//  Created by João Vitor Chaves on 26/02/26.
//

import SwiftUI

struct Item: Identifiable{
    let id = UUID()
    var title: String
    var content: String
}
