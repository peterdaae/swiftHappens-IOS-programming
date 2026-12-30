//
//  InstagramProfileView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 22/09/2026.
//

import SwiftUI
import PhotosUI

struct InstagramProfileView: View {
    
    // TODO: - Follow Action
    //@State private var isFollowed: Bool
    
    //Variables PhotosPicker
    @State private var selectedProfileItem: PhotosPickerItem?
    @State private var profileImage: UIImage?
    
    //Variballes CameraPicker
    @State private var posts: [UIImage] = []
    @State private var showCamera: Bool = false
    @State private var cameraImage: UIImage?
    
    private let columns = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2)
    ]
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                // TODO: - Profile
                
                HStack(spacing: 28){
                    
                    PhotosPicker(
                        selection: $selectedProfileItem,
                        matching: .images) {
                            
                            ZStack(){
                                Circle()
                                    .fill(.gray.opacity(0.2))
                                
                                //If we have a profile image
                                if let profileImage {
                                    Image(uiImage: profileImage)
                                        .resizable()
                                        .scaledToFill()
                                }
                            }
                            .frame(width: 90, height: 90)
                            .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                        .onChange(of: selectedProfileItem) { oldItem,
                            newItem in
                            
                            //For async task like a separate thread
                            Task {
                                guard let data = try? await newItem?.loadTransferable(
                                    type: Data.self),
                                    let image = UIImage(data: data)
                                    else {
                                    return
                                }
                                
                                profileImage = image
                            }
                            
                        }
                    
                    HStack(spacing: 24){
                        VStack(spacing: 2){
                            Text("Posts").font(.headline)
                            Text("212").font(.subheadline)
                        }
                        
                        VStack(spacing: 2){
                            Text("Followers").font(.headline)
                            Text("18M").font(.subheadline)
                        }
                        
                        VStack(spacing: 2){
                            Text("Following").font(.headline)
                            Text("1").font(.subheadline)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                VStack(alignment: .leading, spacing: 3){
                    Text("Cristiano Ronaldo").fontWeight(.semibold)
                    Text("⚽️ A short bio to describe yourself.")
                    Text("💵 Cash is king.")
                    Label("cristiano@ronaldo.com", systemImage: "link").fontWeight(.semibold)
                        .foregroundStyle(.blue)
                        .padding(.top, 4)
                }
                HStack(spacing: 8){
                    Button("Follow"){
                        // TODO: - Action Button
                    }
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 34)
                    .background(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    
                    Button("Message"){
                        // TODO: - Action Button
                    }
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 34)
                    .background(.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    
                }
                
                LazyVGrid(columns: columns, spacing: 2) {
                    ForEach(posts, id: \.self) { post in
                        Image(uiImage: post)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 160)
                            .clipped()
                    }
                }
                .padding(.horizontal, -16)
            }
            .padding(.horizontal)
        }
        .navigationTitle("Cristiano Ronaldo")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) { //TODO: - ADD TO WORKOUT PROJECT
                Button {
                    //Action
                    cameraImage = nil
                    showCamera = true
                } label: {
                    //Utseende
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showCamera) {
            //Ondismiss when sheet is closed
            if let cameraImage {
                posts.insert(cameraImage, at: 0)
            }
        } content: {
            //View for the sheet when open
            CameraPicker(image: $cameraImage)
                .ignoresSafeArea()
        }

    }
}

#Preview {
    NavigationStack{
        InstagramProfileView()
    }
}
