//
//  AvatarEditorView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI
import PhotosUI

struct AvatarEditorView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var avatarImageData: Data?
    @State private var showingCamera = false
    @State private var showingImagePicker = false
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // 预览头像
                ZStack {
                    if let imageData = avatarImageData,
                       let uiImage = UIImage(data: imageData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color.blue, lineWidth: 2)
                            )
                    } else if let userAvatar = drinkDataStore.preferences.userAvatar {
                        if userAvatar.hasPrefix("image://") {
                            Image(userAvatar.replacingOccurrences(of: "image://", with: ""))
                                .resizable()
                                .scaledToFill()
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.blue, lineWidth: 2)
                                )
                        } else {
                            Text(getInitials(from: drinkDataStore.preferences.userName ?? "记一杯用户"))
                                .font(.largeTitle)
                                .fontWeight(.semibold)
                                .frame(width: 120, height: 120)
                                .background(Color.orange.opacity(0.2))
                                .clipShape(Circle())
                        }
                    } else {
                        Text(getInitials(from: drinkDataStore.preferences.userName ?? "记一杯用户"))
                            .font(.largeTitle)
                            .fontWeight(.semibold)
                            .frame(width: 120, height: 120)
                            .background(Color.orange.opacity(0.2))
                            .clipShape(Circle())
                    }
                }
                .frame(width: 120, height: 120)
                
                Text("头像预览")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                // 选择头像方式
                VStack(spacing: 15) {
                    Text("选择头像")
                        .font(.headline)
                        .padding(.bottom, 10)
                    
                    // 拍照
                    Button(action: {
                        showingCamera = true
                    }) {
                        HStack {
                            Image(systemName: "camera.fill")
                                .foregroundColor(.white)
                            Text("拍照")
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                    }
                    
                    // 从相册选择
                    PhotosPicker(selection: $selectedPhoto, matching: .images, photoLibrary: .shared()) {
                        HStack {
                            Image(systemName: "photo.fill")
                                .foregroundColor(.white)
                            Text("从相册选择")
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                    }
                    .onChange(of: selectedPhoto) { newPhoto in
                        if let newPhoto = newPhoto {
                            loadTransferable(from: newPhoto)
                        }
                    }
                    
                    // 使用默认头像
                    Button(action: {
                        updateAvatarPreference(nil)
                        showAlert(message: "头像已重置为默认")
                    }) {
                        HStack {
                            Image(systemName: "person.fill")
                                .foregroundColor(.white)
                            Text("使用默认头像")
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray)
                        .cornerRadius(10)
                    }
                }
                .padding()
                
                Spacer()
            }
            .padding()
            .navigationTitle("头像编辑")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("取消") {
                    presentationMode.wrappedValue.dismiss()
                },
                trailing: Button("保存") {
                    saveAvatar()
                }
            )
            .sheet(isPresented: $showingCamera) {
                ImagePicker(cameraMode: true) { image in
                    avatarImageData = image.jpegData(compressionQuality: 0.8)
                    showingCamera = false
                }
            }
            .alert("提示", isPresented: $showingAlert) {
                Button("确定") { }
            } message: {
                Text(alertMessage)
            }
            .themeBackground() // 应用主题背景
        }
    }
    
    private func loadTransferable(from photo: PhotosPickerItem) {
        Task {
            do {
                if let data = try await photo.loadTransferable(type: Data.self) {
                    await MainActor.run {
                        avatarImageData = data
                    }
                }
            } catch {
                showAlert(message: "加载图片失败: \(error.localizedDescription)")
            }
        }
    }
    
    private func saveAvatar() {
        if let imageData = avatarImageData {
            // 保存到临时文件并设置为头像
            let fileName = "user_avatar_\(Date().timeIntervalSince1970).jpg"
            let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
            let fileURL = documentsDirectory.appendingPathComponent(fileName)
            
            do {
                try imageData.write(to: fileURL)
                let newPreferences = UserPreferences(
                    weeklyDrinkGoal: drinkDataStore.preferences.weeklyDrinkGoal,
                    weeklySugarLimit: drinkDataStore.preferences.weeklySugarLimit,
                    weeklyCaffeineLimit: drinkDataStore.preferences.weeklyCaffeineLimit,
                    userAvatar: "image://\(fileName)", // 使用自定义协议标识本地文件
                    userName: drinkDataStore.preferences.userName,
                    userBio: drinkDataStore.preferences.userBio
                )
                drinkDataStore.updatePreferences(newPreferences)
                showAlert(message: "头像已保存")
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    presentationMode.wrappedValue.dismiss()
                }
            } catch {
                showAlert(message: "保存头像失败: \(error.localizedDescription)")
            }
        } else {
            // 如果没有选择新图片，只是关闭视图
            presentationMode.wrappedValue.dismiss()
        }
    }
    
    private func updateAvatarPreference(_ avatarPath: String?) {
        let newPreferences = UserPreferences(
            weeklyDrinkGoal: drinkDataStore.preferences.weeklyDrinkGoal,
            weeklySugarLimit: drinkDataStore.preferences.weeklySugarLimit,
            weeklyCaffeineLimit: drinkDataStore.preferences.weeklyCaffeineLimit,
            userAvatar: avatarPath,
            userName: drinkDataStore.preferences.userName,
            userBio: drinkDataStore.preferences.userBio
        )
        drinkDataStore.updatePreferences(newPreferences)
    }
    
    private func showAlert(message: String) {
        alertMessage = message
        showingAlert = true
    }
    
    // 获取用户名首字母的辅助函数
    private func getInitials(from name: String) -> String {
        let components = name.components(separatedBy: " ")
        var initials = ""
        
        for component in components {
            if let firstChar = component.first {
                initials += String(firstChar)
                if initials.count >= 2 { break } // 只取前两个字符
            }
        }
        
        return initials.isEmpty ? "?" : initials.uppercased()
    }
}

// 系统相机视图控制器包装器
struct ImagePicker: UIViewControllerRepresentable {
    var cameraMode: Bool
    var onImagePicked: (UIImage) -> Void
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.onImagePicked(image)
            }
            picker.dismiss(animated: true)
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true)
        }
    }
}

struct AvatarEditorView_Previews: PreviewProvider {
    static var previews: some View {
        AvatarEditorView()
            .environmentObject(DrinkDataStore())
    }
}