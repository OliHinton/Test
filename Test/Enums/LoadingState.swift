//
//  LoadingState.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation

enum LoadingState {
    case loading, loaded([User]), failed(ApiError)
}
