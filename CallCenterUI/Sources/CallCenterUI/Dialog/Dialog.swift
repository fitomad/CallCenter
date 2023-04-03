//
//  SwiftUIView.swift
//  
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import SwiftUI

public struct Dialog<Content: View, User: View, Detail: View>: View {
    private let alignment: Alignment
    private let content: Content
    private let avatar: User
    private let details: Detail
    
    public var body: some View {
        dialogView
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    @ViewBuilder private var dialogView: some View {
        switch self.alignment {
            case .leading:
                leadingDialog
            case .trailing:
                trailingDialog
        }
    }
    
    private var leadingDialog: some View {
        HStack(alignment: .top, spacing: 8.0) {
            avatar
            
            VStack(alignment: .leading, spacing: 8.0) {
                details
                
                content
                    .multilineTextAlignment(.leading)
            }
            
            Spacer()
                .frame(width: 100)
        }
        .frame(maxHeight: .infinity)
    }
    
    private var trailingDialog: some View {
            HStack(alignment: .top, spacing: 8.0) {
                Spacer()
                    .frame(width: 100)
                
                VStack(alignment: .trailing, spacing: 8.0) {
                    details
                    
                    content
                        .multilineTextAlignment(.trailing)
                }
                .frame(maxHeight: .infinity)
                
                avatar
            }
            .frame(maxHeight: .infinity)
    }
    
    public init(alignment: Alignment = .leading, @ViewBuilder _ content: @escaping () -> Content, @ViewBuilder avatar: @escaping () -> User, @ViewBuilder details: @escaping () -> Detail) {
        self.alignment = alignment
        
        self.content = content()
        self.avatar = avatar()
        self.details = details()
    }
    
    public init(alignment: Alignment = .leading, @ViewBuilder _ content: @escaping () -> Content, @ViewBuilder avatar: @escaping () -> User) where Detail == EmptyView {
        self.init(alignment: alignment, content, avatar: avatar, details: { EmptyView() })
    }
    
    public init(alignment: Alignment = .leading, @ViewBuilder _ content: @escaping () -> Content) where User == EmptyView, Detail == EmptyView {
        self.init(alignment: alignment, content, avatar: { EmptyView() }, details: { EmptyView() })
    }
}

struct Dialog_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView([ .vertical ], showsIndicators: false) {
            LazyVStack(spacing: 16) {
                ForEach(0...100, id: \.self) { _ in
                    Dialog {
                        Text("Sí, por supuesto. El número de serie es 123456789 y mi información de contacto es mi correo electrónico john.doe@email.com y mi número de teléfono es 555-123-4567.")
                            .font(.body)
                            .padding(8)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8.0)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .fixedSize(horizontal: false, vertical: true)
                        
                    } avatar: {
                        Circle().fill(Color.green)
                            .frame(width: 50, height: 50)
                    } details: {
                        Text("Readed @ 11:32")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 8)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(height: 80)
                }
            }
        }
        .frame(maxHeight: .infinity)
    }
}
