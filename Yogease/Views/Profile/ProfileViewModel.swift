
//
//  ProfileViewModel.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI
import Combine

class ProfileViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var profileImage: UIImage? = nil
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadProfile()
    }
    
    func saveProfile() {
        UserDefaults.standard.set(name, forKey: "userName")
        
        if let profileImage = profileImage,
           let data = profileImage.jpegData(compressionQuality: 0.8) {
            UserDefaults.standard.set(data, forKey: "profileImageData")
        }
    }
    
    func loadProfile() {
        name = UserDefaults.standard.string(forKey: "userName") ?? ""
        
        if let data = UserDefaults.standard.data(forKey: "profileImageData") {
            profileImage = UIImage(data: data)
        }
    }
}
