//
//  ContentView.swift
//  todo-list-swiftui
//
//  Created by João Vitor Chaves on 26/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var itens: [Item] = []
    @State private var title: String = ""
    @State private var content: String = ""
    
    var body: some View {
        
        VStack{
            
            HStack{
                Text("To-Do List")
                    .font(.largeTitle)
                
            }
            
            ForEach(itens) { item in
                HStack{
                    Text(item.title).font(.headline)
                    Text(item.content)
                    Button("Remover"){
                        if let index = itens.firstIndex(where: {$0.id == item.id
                        }){
                            itens.remove(at: index)
                        }
                    }
                }
            }
            
            HStack{
                VStack{
                    TextField("Digite o título", text: $title)
                        .textFieldStyle(.roundedBorder)
                    TextField("Digite o conteúdo", text: $content)
                        .textFieldStyle(.roundedBorder)
                }
                Button("""
                    Adicionar
                    Tarefa
                    """)
                {
                    addItem(title: title, content: content)
                }.border(.tint, width: 2)
            }.padding()
            
        }.padding()
        
    }
    
    func addItem(title: String, content: String) {
        
        let item = Item(title: title, content: content)
        
        itens.append(item)
        
        self.title = ""
        self.content = ""
        
    }
}

#Preview {
    ContentView()
}
