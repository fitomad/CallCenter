//
//  SwiftUIView.swift
//  
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import SwiftUI

public struct Dialog<Content: View, User: View, Detail: View>: View {
    internal let content: Content
    internal let avatar: User
    internal let details: Detail
    
    public var body: some View {
        GeometryReader { parent in
            HStack(alignment: .top, spacing: 8.0) {
                avatar
                
                VStack(alignment: .leading, spacing: 8.0) {
                    details
                    
                    content
                }
            }
            .frame(width: (parent.size.width - (parent.size.width * 0.20)))
        }
    }
    
    public init(@ViewBuilder _ content: @escaping () -> Content, @ViewBuilder avatar: @escaping () -> User, @ViewBuilder details: @escaping () -> Detail) {
        self.content = content()
        self.avatar = avatar()
        self.details = details()
    }
    
    public init(@ViewBuilder _ content: @escaping () -> Content, @ViewBuilder avatar: @escaping () -> User) where Detail == EmptyView {
        self.init(content, avatar: avatar, details: { EmptyView() })
    }
    
    public init(@ViewBuilder _ content: @escaping () -> Content) where User == EmptyView, Detail == EmptyView {
        self.init(content, avatar: { EmptyView() }, details: { EmptyView() })
    }
}

struct Dialog_Previews: PreviewProvider {
    static var previews: some View {
        Dialog {
            Text("Sí, por supuesto. El número de serie es 123456789 y mi información de contacto es mi correo electrónico john.doe@email.com y mi número de teléfono es 555-123-4567.")
                .font(.body)
                .multilineTextAlignment(.leading)
                .padding(8)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8.0)
                .frame(maxWidth: .infinity)
                
        } avatar: {
            Avatar(from: .resource(name: "Mary"))
                .frame(width: 50, height: 50)
        } details: {
            Text("enviado @ 11:32")
                .font(.footnote)
                .foregroundColor(.secondary)
                .padding(.horizontal, 8)
        }
    }
}
