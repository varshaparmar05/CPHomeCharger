//
//  CPAtHomeView.swift
//  ChargePointAtHomeSDK
//
//  Created by Chandana Mannam on 07/07/25.
//

import SwiftUI
import ChargePointUISDK
import ChargePointSignUpFlowSDK
import ChargePointAccountsSDK
struct CPAtHomeView: View {
    public var navigationController: UINavigationController
    @ObservedObject var signUpFlowCoordinator:AppCoordinator
    let tabBarVisibilityModel: TabBarVisibilityViewModel
    let guestViewModel: CPGuestAccountViewModel
    let bottomSheetViewModel: CPLoginOptionSheetViewModel
    @ObservedObject var appleViewModel: CPSignInWithAppleViewModel
    public init(navigationController: UINavigationController, tabBarVisibilityModel: TabBarVisibilityViewModel,
                signUpFlowCoordinator:AppCoordinator, guestViewModel: CPGuestAccountViewModel, bottomSheetViewModel: CPLoginOptionSheetViewModel, appleViewModel: CPSignInWithAppleViewModel) {
        self.navigationController = navigationController
        self.tabBarVisibilityModel = tabBarVisibilityModel
        self.signUpFlowCoordinator = signUpFlowCoordinator
        self.guestViewModel = guestViewModel
        self.bottomSheetViewModel = bottomSheetViewModel
        self.appleViewModel = appleViewModel
    }
    
    var body: some View {
        ZStack {
            CPUITheme.appBlackTransperentColor
                .opacity(CPUIDimensions.Sheet.opacity)
                .edgesIgnoringSafeArea(.all)
            CPGuestAccountView(
                viewModel: guestViewModel,
                bottomSheetViewModel: bottomSheetViewModel,
                appleViewModel: self.appleViewModel,
                tabBarVisibilityModel: self.tabBarVisibilityModel, title: CPProfileConstants.LocalizedStrings.loginGuestViewAccount, onSignUpStart: {
                    self.navigationController.dismiss(animated: true)
                }, showLoginOptionBottomSheet: true,
                toDismiss: {
                    self.navigationController.dismiss(animated: true)
                }
            )
        }
    }
}
