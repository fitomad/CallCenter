//
//  DateFormatter+User.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

extension DateFormatter {
    static let phoneCallDateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        return dateFormatter
    }()
}
