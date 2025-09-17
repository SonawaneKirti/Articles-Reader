//
//  SearchViewModel.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

class SearchViewModel {
    private var allArticles: [Article] = []
    private(set) var filteredArticles: [Article] = []

    var isFiltering: Bool = false

    func setArticles(_ articles: [Article]) {
        allArticles = articles
        filteredArticles = articles
    }

    func filter(with query: String) {
        if query.isEmpty {
            filteredArticles = allArticles
            isFiltering = false
        } else {
            filteredArticles = allArticles.filter {
                $0.title.lowercased().contains(query.lowercased())
            }
            isFiltering = true
        }
    }

    func article(at index: Int) -> Article {
        return filteredArticles[index]
    }

    var count: Int {
        return filteredArticles.count
    }
}
