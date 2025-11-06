//
//  NotesView.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import SwiftUI

struct NotesView: View {
    @AppStorage("notesText") private var notesText = ""
    
    var body: some View {
        VStack(spacing: 16) {
            Text("📝 Notes")
                .font(.title.bold())
            
            TextEditor(text: $notesText)
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.3))
                )
            
            Spacer()
        }
        .padding()
        .navigationTitle("Notes")
    }
}

#Preview {
    NotesView()
}
