//
//  CashPaymentSheet.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Sheet content for cash payment with a fixed numeric keypad.
struct CashPaymentSheet: View {
    @Bindable var viewModel: CheckoutViewModel
    let onConfirm: () -> Void
    
    var body: some View {
        NavigationStack {
            VStack {
                CashTotalRow(total: viewModel.total)
                
                AmountDisplay(text: viewModel.givenAmountText)
                
                CashChangeRow(changeAmount: viewModel.changeAmount)

                Divider()
                
                NumericKeypad(viewModel: viewModel)
                
                CashConfirmButton(
                    canConfirm: viewModel.canConfirmCash,
                    onConfirm: onConfirm
                )
            }
            .padding()
            .navigationTitle("Barzahlung")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel, action: { viewModel.showCashOverlay = false} )}
            }
        }
    }
}
