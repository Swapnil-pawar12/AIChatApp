//
//  ChatView.swift
//  AI
//
//  Created by apple on 15/03/26.
//

import SwiftUI

struct ChatView: View {
    @State private var text: String = ""
    @State private var textHeight: CGFloat = 40 // initial height
    let maxHeight: CGFloat = 150
    var body: some View {
        ZStack {
            VStack {
                TextEditor(text: $text)
                    .frame(height: min(textHeight, maxHeight)) // clamp to maxHeight
                    .padding(4)
                    .background(RoundedRectangle(cornerRadius: 10).stroke(Color.gray))
                    .onChange(of: text) { _ in
                        DispatchQueue.main.async {
                            let size = CGSize(width: UIScreen.main.bounds.width - 32, height: .infinity)
                            let estimatedHeight = text.heightWithConstrainedWidth(width: size.width, font: UIFont.systemFont(ofSize: 17))
                            textHeight = max(40, estimatedHeight + 16) // add some padding
                        }
                    }
            }
        }
    }
}

#Preview {
    ChatView()
}
extension String {
    func heightWithConstrainedWidth(width: CGFloat, font: UIFont) -> CGFloat {
        let nsString = self as NSString
        let boundingBox = nsString.boundingRect(
            with: CGSize(width: width, height: .greatestFiniteMagnitude),
            options: [.usesLineFragmentOrigin, .usesFontLeading],
            attributes: [.font: font],
            context: nil
        )
        return ceil(boundingBox.height)
    }
}
