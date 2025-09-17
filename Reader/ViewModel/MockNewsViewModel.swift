//
//  MockNewsViewModel.swift
//  Reader
//
//  Created by Akash Auti on 17/09/25.
//

class MockNewsViewModel: NewsViewModel {
    var didFetch = false

    override func fetchArticles(completion: @escaping () -> Void) {
        didFetch = true
        self.articles = [
            Article(author: "Test Author", title: "Test Title", urlToImage: nil)
        ]
        completion()
    }

    override var count: Int {
        return articles.count
    }

    override func article(at index: Int) -> Article {
        return articles[index]
    }
}
