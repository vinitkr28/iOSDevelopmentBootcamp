//
//  MoviesViewController.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import SwiftUI
import UIKit

class MoviesViewController: UIViewController {

    private let viewModel: MovieListViewModel
    private var cancellables: Set<AnyCancellable> = []

    init(viewModel: MovieListViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        searchBar.placeholder = "Search"
        searchBar.delegate = self
        return searchBar
    }()

    lazy var moviesTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

//        searchBar.delegate = self
        setupUI()
        
        viewModel.$loadingCompleted
            .receive(on: DispatchQueue.main)
            .sink {[weak self] completed in
                if completed {
                    // reload the tableview
                    self?.moviesTableView.reloadData()
                }
            }.store(in: &cancellables)
    }

    private func setupUI() {
        view.backgroundColor = .white

        //register cells
        moviesTableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "MovieTableViewCell"
        )

        let stackView = UIStackView()
        stackView.axis = .vertical

        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stackView)

        // Pin the stack view to the safe area so it fits on screen
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        stackView.addArrangedSubview(searchBar)
        stackView.addArrangedSubview(moviesTableView)
    }
}

extension MoviesViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        viewModel.movies.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        let movie = viewModel.movies[indexPath.row]
        
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieTableViewCell",
            for: indexPath
        )
        var content = cell.defaultContentConfiguration()
//        content.text = "Hello Wrld!"
        content.text = movie.title
        cell.contentConfiguration = content
        return cell
    }
}

extension MoviesViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.setSearchText(searchText)
    }
}

struct MovieViewControllerRepresentable: UIViewControllerRepresentable {
    typealias UIViewControllerType = MoviesViewController

    func updateUIViewController(
        _ uiViewController: MoviesViewController,
        context: Context
    ) {

    }

    func makeUIViewController(context: Context) -> MoviesViewController {
        MoviesViewController(
            viewModel: MovieListViewModel(httpClient: HTTPClient())
        )
    }
}

#Preview {
    MovieViewControllerRepresentable()
}
