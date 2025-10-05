//
//  HTTPUtility.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 17/09/25.
//

import Foundation

    // MARK: - Network Error
enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case networkError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError:
            return "Failed to decode data"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        }
    }
}

protocol NetworkServiceProtocol {
    func fetchList<T:Decodable>(urlString: String, resultType: T.Type, completion: @escaping(Result<[T], NetworkError>) -> Void)
}

class HTTPUtility: NetworkServiceProtocol {
    func fetchList<T>(urlString: String, resultType: T.Type, completion: @escaping (Result<[T], NetworkError>) -> Void) where T : Decodable {
        
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "Get"
        
        
        URLSession.shared.dataTask(with: urlRequest) { data, resopnse, error in
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(.networkError(error)))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(.noData))
                }
                return
            }
            
            do {
                let movieResponse = try JSONDecoder().decode([T].self,from: data)
                completion(.success(movieResponse))
                
            }catch {
                DispatchQueue.main.async {
                    completion(.failure(.decodingError))
                }
            }
            
            
        }.resume()
    }
}
