import SwiftUI

struct Loading: View {
    @ObservedObject private var soundManager = SoundManager.shared
    @State var isMenu = false
    
    var body: some View {
        ZStack {
            Color.clear
                .overlay {
                    Image("bgload")
                        .resizable()
                        .ignoresSafeArea()
                }
                .ignoresSafeArea()
         
            VStack {
                Text("Ocean Fortune")
                    .font(.custom("Poppins-Bold", size: 56))
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 0, y: 1)
                    .multilineTextAlignment(.center)
                
                Spacer()
                
                Text("Loading...")
                    .font(.custom("Poppins-Bold", size: 36))
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 0, y: 1)
                    .multilineTextAlignment(.center)
                
                ProgressView()
                    .tint(.white)
                    .scaleEffect(1.5)
            }
            .padding()
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                isMenu = true
            }
        }
        .fullScreenCover(isPresented: $isMenu) {
            Meny()
        }
    }
}

#Preview {
    Loading()
}
