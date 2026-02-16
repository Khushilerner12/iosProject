//
//  RepoListViewModel.swift
//  ApiCall
//
//  Created by Droisys Admin on 14/02/26.
//

import Foundation


class RepoListViewModel {
    
    private var repos: [Repository] = []
    var reloadTableView: (() -> Void)?
    
    var numberOfRows: Int {
        return repos.count
    }
    
    func repoAtIndex(_ index: Int) -> Repository {
        return repos[index]
    }
    
    func fetchRepos() {
        APIService.shared.fetchRepos(org: "square") { [weak self] result in
            switch result {
            case .success(let repos):
                self?.repos = repos
                DispatchQueue.main.async {
                    self?.reloadTableView?()
                }
            case .failure(let error):
                print("Error:", error)
            }
        }
    }
}
