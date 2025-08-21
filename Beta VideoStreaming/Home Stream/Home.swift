//
//  Home.swift
//  Beta VideoStreaming
//
//  Created by Jake Abdiel Corrales Cespedes on 2/25/25.
//


import SwiftUI
import AVKit

struct HomeView: View {
    @State private var player: AVPlayer?
    @State private var chatMessages: [ChatMessage] = []
    @State private var newMessage: String = ""
    
    var body: some View {
        HStack(spacing: 0) {
            // Main content area
            VStack {
                if let player = player {
                    VideoPlayer(player: player)
                        .frame(maxWidth: .infinity)
                        .aspectRatio(16/9, contentMode: .fit)
                } else {
                    Text("Cargando video...")
                        .frame(maxWidth: .infinity)
                        .aspectRatio(16/9, contentMode: .fit)
                        .background(Color.black.opacity(0.8))
                        .foregroundColor(.white)
                }
                
                // Stream info
                VStack(alignment: .leading, spacing: 8) {
                    Text("Radio Lira")
                        .font(.title)
                        .bold()
                    
                    Text("En vivo")
                        .foregroundColor(.red)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.red.opacity(0.2))
                        .cornerRadius(4)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemBackground))
            }
            .frame(maxWidth: .infinity)
            
            // Chat section
            VStack {
                Text("Chat en vivo")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(chatMessages) { message in
                            ChatBubble(message: message)
                        }
                    }
                    .padding()
                }
                
                // Chat input
                HStack {
                    TextField("Enviar mensaje...", text: $newMessage)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    Button(action: sendMessage) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                    .padding(.trailing)
                }
                .padding(.vertical, 8)
                .background(Color(.systemGray6))
            }
            .frame(width: 300)
            .background(Color(.systemGray6))
        }
        .onAppear {
            startStreaming()
            // Simulate some chat messages
            chatMessages = [
                ChatMessage(id: 1, username: "Usuario1", message: "¡Hola a todos!"),
                ChatMessage(id: 2, username: "Usuario2", message: "¿Cómo va el stream?"),
                ChatMessage(id: 3, username: "Usuario3", message: "¡Me encanta este contenido!")
            ]
        }
    }
    
    private func startStreaming() {
        guard let url = URL(string: "https://streamlov.alsolnet.com/radiolira/live/playlist.m3u8") else {
            print("URL no válida")
            return
        }
        player = AVPlayer(url: url)
        player?.play()
    }
    
    private func sendMessage() {
        guard !newMessage.isEmpty else { return }
        let message = ChatMessage(id: chatMessages.count + 1, username: "Tú", message: newMessage)
        chatMessages.append(message)
        newMessage = ""
    }
}

struct ChatMessage: Identifiable {
    let id: Int
    let username: String
    let message: String
}

struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(message.username)
                .font(.caption)
                .foregroundColor(.blue)
            Text(message.message)
                .font(.body)
        }
        .padding(8)
        .background(Color(.systemBackground))
        .cornerRadius(8)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
