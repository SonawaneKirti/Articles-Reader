//
//  Article.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

import Foundation

struct NewsResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

struct Article: Codable {
    let author: String?
    let title: String
    let urlToImage: String?
}
