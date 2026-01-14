//
//  GoblinzExtensionMainView.swift
//  GoblinzExtension
//
//  Created by Dean Turpin on 14/01/2026.
//

import SwiftUI

struct GoblinzExtensionMainView: View {
    var parameterTree: ObservableAUParameterGroup
    
    var body: some View {
        ParameterSlider(param: parameterTree.global.gain)
    }
}
