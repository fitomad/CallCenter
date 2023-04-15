import SwiftUI

public struct Response: View {
    @Binding var title: String
    @Binding var text: String
    @Binding var isLoading: Bool
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .textStyle(.title)
                .frame(maxHeight: .infinity)
            
            if isLoading {
                ProgressView(NSLocalizedString("RESPONSE_WAITING_MESSAGE", bundle: .module, comment: ""))
                    .progressViewStyle(.circular)
                    .controlSize(.small)
            } else {
                Text(text)
                    .textStyle(.body)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxHeight: .infinity)
    }
    
    public init(title: String, text: Binding<String>) {
        let localizedTitle = NSLocalizedString(title, comment: "")
        self.init(title: .constant(localizedTitle), text: text, loading: .constant(false))
    }
    
    public init(title: Binding<String>, text: Binding<String>) {
        self.init(title: title, text: text, loading: .constant(false))
    }
    
    public init(title: String, text: Binding<String>, loading: Binding<Bool>) {
        let localizedTitle = NSLocalizedString(title, bundle: .main, comment: "")
        self.init(title: .constant(localizedTitle), text: text, loading: loading)
    }
    
    
    public init(title: Binding<String>, text: Binding<String>, loading: Binding<Bool>) {
        self._title = title
        self._text = text
        self._isLoading = loading
    }
}

struct Response_Previews: PreviewProvider {
    static var previews: some View {
        Response(title: .constant("The Title"), text: .constant("This is the response"))
    }
}
