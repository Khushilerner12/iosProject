//
//  RepoListViewController.swift
//  ApiCall
//
//  Created by Droisys Admin on 14/02/26.
//

import UIKit

class RepoListViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    private let viewModel = RepoListViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.reloadTableView = { [weak self] in
            self?.tableView.reloadData()
        }
        
        viewModel.fetchRepos()
    }
    
}

extension RepoListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRows
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "repo", for: indexPath) as! ReposCell
        let repo = viewModel.repoAtIndex(indexPath.row)
        cell.configure(with: repo)
        
        return cell
        
    }
    
    
}
