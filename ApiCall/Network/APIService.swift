//
//  APIService.swift
//  ApiCall
//
//  Created by Droisys Admin on 14/02/26.
//

import Foundation

class APIService {
    
    static let shared = APIService()
    private init() {}
    
    func fetchRepos(org: String, completion: @escaping (Result<[Repository], Error>) -> Void) {
        
        let urlString = "https://api.github.com/orgs/\(org)/repos"
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            
            do {
                let repos = try JSONDecoder().decode([Repository].self, from: data)
                completion(.success(repos))
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
}

