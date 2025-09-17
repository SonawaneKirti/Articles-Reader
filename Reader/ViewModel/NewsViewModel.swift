//
//  NewsViewModel.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

import Foundation

class NewsViewModel {
       private let service = NewsAPIService()
       private let articleRepository = ArticleRepository()
       var articles: [Article] = []

       func fetchArticles(completion: @escaping () -> Void) {
           service.fetchNews { [weak self] articles in
               guard let self = self else { return }
               if let articles = articles {
                   self.articles = articles
                   // Save to Core Data
                   self.articleRepository.saveArticlesToCoreData(articles)
               } else {
                   // Load from Core Data if API fails
                   self.articles = self.articleRepository.fetchArticlesFromCoreData()
               }

               DispatchQueue.main.async {
                   completion()
               }
           }
       }

       func article(at index: Int) -> Article {
           return articles[index]
       }

       var count: Int {
           return articles.count
       }
}
