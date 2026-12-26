//
//  TransactionListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 10/12/26.
//

import CoreData
import SwiftUI

struct TransactionListView: View {

    @FetchRequest var transactions: FetchedResults<Transaction>

    let onDeleteTransaction: (Transaction) -> Void

    init(
        request: NSFetchRequest<Transaction>,
        onDeleteTransaction: @escaping (Transaction) -> Void
    ) {
        _transactions = FetchRequest(fetchRequest: request)
        self.onDeleteTransaction = onDeleteTransaction
    }

    init(request: NSFetchRequest<Transaction>) {
        _transactions = FetchRequest(fetchRequest: request)
        self.onDeleteTransaction = { _ in }
    }

    var body: some View {
        if transactions.isEmpty {
            Text("No transactions.")
        } else {
            List {
                ForEach(transactions) { transaction in
                    HStack {
                        Text(transaction.title ?? "")
                        Spacer()
                        Text(
                            transaction.total as NSNumber,
                            formatter: NumberFormatter.currency
                        )
                    }
                }.onDelete { offsets in
                    offsets.map { transactions[$0] }.forEach(
                        onDeleteTransaction
                    )
                }
            }
        }
    }
}

//#Preview {
//    TransactionListView(request: <#NSFetchRequest<Transaction>#>)
//}
