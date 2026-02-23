//
//  ContentView.swift
//  PranaApp
//
//  Created by Usuario Final on 11/02/26.
//
import SwiftUI

struct ContentView: View {
    @State private var selectedType: String = "Todos"
    
    var filteredClasses: [PranaClass] {
        if selectedType == "Todos" {
            return sampleClasses
        } else {
            return sampleClasses.filter { $0.type == selectedType }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack {
                
                Picker("Tipo", selection: $selectedType) {
                    Text("Todos").tag("Todos")
                    Text("Yoga").tag("Yoga")
                    Text("Telas y Aro").tag("Telas")
                    Text("Danza").tag("Danza")
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                List(filteredClasses) { pranaClass in
                    NavigationLink(destination: ClassDetailView(pranaClass: pranaClass)) {
                        HStack {
                            VStack(alignment: .leading) {
                                
                                Image(pranaClass.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 240)
                                    .clipped()
                                    .cornerRadius(15)
                                
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(pranaClass.name)
                                        .font(.headline)
                                    
                                    Text(pranaClass.instructor)
                                        .foregroundColor(.gray)
                                    
                                    Text(pranaClass.schedule)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                                .padding(.horizontal)
                            }
                            .padding(.vertical, 8)

                        }
                    }
                }
            }
            .navigationTitle("Clases Prana")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

