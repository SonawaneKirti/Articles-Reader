//
//  BookmarkedListViewController.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

import UIKit

class BookmarkedListViewController: UIViewController {

    @IBOutlet weak var listTableView: UITableView!
    
    private var bookmarks: [Article] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Bookmarked Articles"
        view.backgroundColor = .systemBackground
        
        bookmarks = BookmarkManager.shared.getBookmarks()
        listTableView.dataSource = self
        listTableView.delegate = self
        
        // Register custom cell from XIB
        let nib = UINib(nibName: "ArticleListTableViewCell", bundle: nil)
        listTableView.register(nib, forCellReuseIdentifier: "ArticleListTableViewCell")
    }
    
    override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            bookmarks = BookmarkManager.shared.getBookmarks()
            listTableView.reloadData()
        }
}

extension BookmarkedListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return bookmarks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ArticleListTableViewCell") as? ArticleListTableViewCell else {
            return UITableViewCell()
        }
        
        cell.configure(with: bookmarks[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        250
    }
    
}
