//
//  ProjectDetailView.swift
//  swiftUIList
//
//  Created by Yaroslav on 1/20/25.
//

import SwiftUI

struct ProjectDetailView: View {
    let project: Project
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Image(project.imageName)
                .resizable()
                .frame(width: 100, height: 100)
            
            Text(project.name)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Time required: \(project.timeRequired)")
                .font(.title3)
            
            Text("Due date: \(formattedDate(project.dueDate))")
                .font(.title3)
            
            Spacer()
        }
        .padding()
        .navigationTitle(project.name)
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}
