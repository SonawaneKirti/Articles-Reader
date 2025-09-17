//
//  ViewController.swift
//  Reader
//
//  Created by Akash Auti on 16/09/25.
//

import UIKit

class ArticleListViewController: UIViewController {
    
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var listTableview: UITableView!
    
    var viewModel = NewsViewModel()
    private let searchViewModel = SearchViewModel()
    private let refreshControl = UIRefreshControl()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
  
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Articles"
        view.backgroundColor = .systemBackground
        searchBar.showsCancelButton = true
        
        listTableview.dataSource = self
        listTableview.delegate = self
        searchBar.delegate = self
        
        setupActivityIndicator()
        setupRefreshControl()
        fetchArticles()
        
        // Register custom cell from XIB
        let nib = UINib(nibName: "ArticleListTableViewCell", bundle: nil)
        listTableview.register(nib, forCellReuseIdentifier: "ArticleListTableViewCell")
    }
    
    @IBAction func didTapRightBarButton(_ sender: UIBarButtonItem) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "BookmarkedListViewController") as! BookmarkedListViewController
            navigationController?.pushViewController(vc, animated: true)
    }
    
    private func setupActivityIndicator() {
        activityIndicator.center = view.center
        activityIndicator.hidesWhenStopped = true
        view.addSubview(activityIndicator)
        activityIndicator.startAnimating()
    }
    
    private func setupRefreshControl() {
        refreshControl.attributedTitle = NSAttributedString(string: "Pull to refresh")
        refreshControl.addTarget(self, action: #selector(refreshArticles), for: .valueChanged)
        listTableview.refreshControl = refreshControl
    }
    
    @objc private func refreshArticles() {
        fetchArticles()
    }
    
    private func fetchArticles() {
        viewModel.fetchArticles {
            self.searchViewModel.setArticles(self.viewModel.articles)
            DispatchQueue.main.async {
                self.listTableview.reloadData()
                self.refreshControl.endRefreshing()
                self.activityIndicator.stopAnimating()
            }
        }
    }
    
    @objc func toggleBookmark(_ sender: UIButton) {
        let article = searchViewModel.article(at: sender.tag)
        BookmarkManager.shared.toggleBookmark(article)
        listTableview.reloadRows(at: [IndexPath(row: sender.tag, section: 0)], with: .automatic)
    }
}

extension ArticleListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return searchViewModel.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let article = searchViewModel.article(at: indexPath.row)
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ArticleListTableViewCell") as? ArticleListTableViewCell else {
            return UITableViewCell()
        }
        cell.bookmarkBtn.tag = indexPath.row
        cell.bookmarkBtn.addTarget(self, action: #selector(toggleBookmark(_:)), for: .touchUpInside)
        cell.configure(with: article)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        250
    }
}

extension ArticleListViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        searchViewModel.filter(with: searchText)
        listTableview.reloadData()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchViewModel.filter(with: "")
        listTableview.reloadData()
    }
}
