//
//  ArticleRepository.swift
//  Reader
//
//  Created by Akash Auti on 17/09/25.
//

import Foundation
import CoreData

class ArticleRepository {
    
    func saveArticlesToCoreData(_ articles: [Article]) {
        let context = CoreDataManager.shared.context

        // Optional: Clear old articles first
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = NSFetchRequest(entityName: "CDArticle")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        try? context.execute(deleteRequest)

        for article in articles {
            let cdArticle = CDArticle(context: context)
            cdArticle.title = article.title
            cdArticle.author = article.author
            cdArticle.urlToImage = article.urlToImage
        }

        CoreDataManager.shared.saveContext()
    }
    
    func fetchArticlesFromCoreData() -> [Article] {
        let context = CoreDataManager.shared.context
        let request: NSFetchRequest<CDArticle> = CDArticle.fetchRequest()
        do {
            let results = try context.fetch(request)
            return results.map {
                Article(
                    author: $0.author ?? "",
                    title: $0.title ?? "",
                    urlToImage: $0.urlToImage,
                )
            }
        } catch {
            print("Error fetching from Core Data: \(error)")
            return []
        }
    }
}
