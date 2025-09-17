//
//  ArticleListTableViewCell.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

import UIKit

class ArticleListTableViewCell: UITableViewCell {

    @IBOutlet weak var bookmarkBtn: UIButton!
    @IBOutlet weak var authorLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var articleImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with article: Article) {
        titleLbl.text = article.title
        authorLbl.text = article.author ?? "Unknown"

            if let urlString = article.urlToImage, let url = URL(string: urlString) {
                loadImage(from: url)
            } else {
                articleImageView.image = UIImage(systemName: "Default_Image")
            }
        
        let isBookmarked = BookmarkManager.shared.isBookmarked(article)
            let imageName = isBookmarked ? "bookmark.fill" : "bookmark"
        bookmarkBtn.setImage(UIImage(systemName: imageName), for: .normal)
        
        }

        private func loadImage(from url: URL) {
            URLSession.shared.dataTask(with: url) { data, _, error in
                guard let data = data, error == nil else { return }
                DispatchQueue.main.async {
                    self.articleImageView.image = UIImage(data: data)
                }
            }.resume()
        }
    
}
