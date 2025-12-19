//
//  CPAtHomeCoordinator.swift
//  ChargePointAtHomeSDK
//
//  Created by Chandana Mannam on 07/07/25.
//

import Foundation
import SwiftUI
import ChargePointHomeChargerSDK
import ChargePointHomeChargerCore
import ChargePointHomeChargerUISDK
import ChargePointUISDK
import ChargePointSignUpFlowSDK
import ChargePointAccountsSDK
import ChargePointNetworkSDK

extension Notification.Name {
    static let initHomeChargerFlowStarted = Notification.Name("initHomeChargerFlowStarted")
}

public class CPAtHomeCoordinator: HomeChargerCoordinator {
    public var navigationController: UINavigationController
    @ObservedObject var signUpFlowCoordinator:AppCoordinator
    private let tabBarVisibilityModel: TabBarVisibilityViewModel
    public init(navigationController: UINavigationController, tabBarVisibilityModel: TabBarVisibilityViewModel,
                signUpFlowCoordinator:AppCoordinator) {
        self.navigationController = navigationController
        self.tabBarVisibilityModel = tabBarVisibilityModel
        self.signUpFlowCoordinator = signUpFlowCoordinator

    }
    
    public override func start() {
        BottomSheetManager.shared = BottomSheetManager(controller: self.navigationController, homeChargerCoordinator: self)
        let user = ChargePointNetKit.User.sharedInstance()
        if let userID = user?.getUserId(), let customHeaderFields = user?.getPolarisHeaderFields() {
            CPTPolarisHomeChargerServiceManager.loadHomeChargerList(
                withCompletion: userID,
                customHeaderFields: customHeaderFields
            ) { _ in
                self.startActivationFlow()
            }
        } else {
            self.startActivationFlow()
        }
    }
    
    public func startActivationFlow() {
        let activationCoordinator = CPTHomeChargerActivationFlowCoordinatorSDK()
        activationCoordinator.navigationController = self.navigationController
        activationCoordinator.hidesBackButton = false
        
        // Handle completion callback
        activationCoordinator.completion = { _, _ in
        }
        activationCoordinator.guestUserCompletion = { _ in
            self.guestViewFlow()
        }
        // Start flow
        activationCoordinator.start()
    }
    
    func guestViewFlow() {
        guard let themeConfig = ChargePointSignUpFlowSDK.BrandSDKConfig.shared.themeConfig,
              let featureConfig = ChargePointSignUpFlowSDK.BrandSDKConfig.shared.featureConfig else {
            return
        }
        let sharedViewModel = SharedViewModel()// This SharedViewModel is from signupSDK
        let bottomSheetViewModel = CPLoginOptionSheetViewModel()
        let appleViewModel = CPSignInWithAppleViewModel(coordinator: self.signUpFlowCoordinator, sharedVM: sharedViewModel)
        sharedViewModel.coordinator = self.signUpFlowCoordinator
       
        let guestViewModel = CPGuestAccountViewModel(
            themeConfig: themeConfig,
            featureConfig: featureConfig,
            sharedViewModel: sharedViewModel, isBottomSheetNeeded: true
        )
        let guestView = CPAtHomeView(navigationController: self.navigationController, tabBarVisibilityModel: self.tabBarVisibilityModel, signUpFlowCoordinator: self.signUpFlowCoordinator, guestViewModel: guestViewModel, bottomSheetViewModel: bottomSheetViewModel, appleViewModel: appleViewModel)
        let hostingController = UIHostingController(rootView: guestView)
        hostingController.view.backgroundColor = .clear
        hostingController.modalPresentationStyle = .overFullScreen
        self.navigationController.present(hostingController, animated: true)
    }
}
