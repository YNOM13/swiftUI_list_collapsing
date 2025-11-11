//
//  ContentView.swift
//  swiftUIList
//
//  Created by Yaroslav on 1/16/25.
//

import SwiftUI

struct ContentView: View {
    var projects: [Project] = [
        Project(name: "Project Moonday",
                backgroundColor: .black,
                textColor: .white,
                imageName: "mondaycom",
                timeRequired: "30min",
                dueDate: Date()),
        Project(name: "Project Tuesday",
                backgroundColor: .gray,
                textColor: .white,
                imageName: "mondaycom",
                timeRequired: "45min",
                dueDate: Date()),
        Project(name: "Project Tuesday",
                backgroundColor: .pink,
                textColor: .white,
                imageName: "mondaycom",
                timeRequired: "45min",
                dueDate: Date()),
        Project(name: "Project Tuesday",
                backgroundColor: .yellow,
                textColor: .black,
                imageName: "mondaycom",
                timeRequired: "45min",
                dueDate: Date()),
        Project(name: "Project Tuesday",
                backgroundColor: .blue,
                textColor: .white,
                imageName: "mondaycom",
                timeRequired: "45min",
                dueDate: Date()),
        Project(name: "Project Tuesday",
                backgroundColor: .green,
                textColor: .white,
                imageName: "mondaycom",
                timeRequired: "45min",
                dueDate: Date()),
        Project(name: "Project Tuesday",
                backgroundColor: .purple,
                textColor: .white,
                imageName: "mondaycom",
                timeRequired: "45min",
                dueDate: Date())
    ]
    
    @State private var expandAll: Bool = false
    
    private var projectListView: some View {
        VStack(spacing: 10) {
            ForEach(projects) { project in
                NavigationLink(destination: ProjectDetailView(project: project)) {
                    VStack {
                        HStack {
                            Image(project.imageName)
                                .frame(width: 20, height: 20)
                            Text(project.name)
                                .font(.system(size: 20, weight: .bold))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding([.leading, .trailing], 5.0)
                        .padding(.bottom, 10.0)
                        Spacer()
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Due date")
                                Text(formattedDate(project.dueDate))
                            }
                            .padding([.leading, .bottom, .trailing], 5.0)
                            
                            Spacer()
                            
                            VStack(alignment: .leading) {
                                Text("Time needed")
                                Text(project.timeRequired)
                            }
                            .padding([.leading, .bottom, .trailing], 10.0)
                        }
                    }
                    .foregroundColor(project.textColor)
                    .padding(10.0)
                    .background(project.backgroundColor)
                    .cornerRadius(10)
                    .frame(height: expandAll ? UIScreen.main.bounds.height * 0.8 : nil)
                    .frame(width: expandAll ? nil : nil)
//                    .frame(width: expandAll ? UIScreen.main.bounds.height * 0.4 : nil)
                }
            }
        }
        .padding(.horizontal, 10)
    }
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    Text("Projects")
                        .font(.system(size: 28, weight: .bold))
                        .multilineTextAlignment(.leading)
                    Spacer()
                    HStack(spacing: 15) {
                        Button(action: {
                            withAnimation {
                                expandAll.toggle()
                            }
                        }) {
                            Image("change_scrolling")
                                .resizable()
                                .frame(width: 28, height: 28)
                        }
                        Button(action: {
                            print("Sort button tapped")
                        }) {
                            Image("sort_projects")
                                .resizable()
                                .frame(width: 28, height: 28)
                        }
                    }
                }
                .padding(.horizontal, 10)
                .padding(.top, 10)
                
                ScrollViewReader { proxy in
                    ScrollView(expandAll ? .vertical : .vertical) {
                        projectListView
                            .onChange(of: expandAll) { _ in
                                proxy.scrollTo(0, anchor: .top)
                            }
                    }
                }
                .navigationBarHidden(true)
                
            }
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

struct Project: Identifiable {
    let id = UUID()
    let name: String
    let backgroundColor: Color
    let textColor: Color
    let imageName: String
    let timeRequired: String
    let dueDate: Date
}

#Preview {
    ContentView()
}
