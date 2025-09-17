//
//  NewsAPIService.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

import Foundation

class NewsAPIService {
    private let apiKey = "3e858a9baa6a470fb9c4f3b09e97f1bf"
    private let baseURL = "https://newsapi.org/v2/top-headlines?country=us"

    func fetchNews(completion: @escaping ([Article]?) -> Void) {
        guard let url = URL(string: "\(baseURL)&apiKey=\(apiKey)") else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard
                let data = data,
                error == nil,
                let newsResponse = try? JSONDecoder().decode(NewsResponse.self, from: data)
            else {
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }

            DispatchQueue.main.async {
                completion(newsResponse.articles)
            }
        }.resume()
    }
}
