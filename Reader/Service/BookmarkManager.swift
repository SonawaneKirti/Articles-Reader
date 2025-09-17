//
//  BookmarkManager.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

class BookmarkManager {
    static let shared = BookmarkManager()

    private var bookmarkedArticles: [Article] = []

    func toggleBookmark(_ article: Article) {
        if isBookmarked(article) {
            bookmarkedArticles.removeAll { $0.title == article.title }
        } else {
            bookmarkedArticles.append(article)
        }
    }

    func isBookmarked(_ article: Article) -> Bool {
        return bookmarkedArticles.contains { $0.title == article.title }
    }

    func getBookmarks() -> [Article] {
        return bookmarkedArticles
    }
}
