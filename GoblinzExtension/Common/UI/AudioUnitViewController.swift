//
//  AudioUnitViewController.swift
//  GoblinzExtension
//
//  Created by Dean Turpin on 14/01/2026.
//

import CoreAudioKit
import SwiftUI

@MainActor
public final class AudioUnitViewController: AUViewController, AUAudioUnitFactory {

    private var currentAU: GoblinzExtensionAudioUnit?
    private var hostingController: HostingController<GoblinzExtensionMainView>?

    public override func viewDidLoad() {
        super.viewDidLoad()
        // optional placeholder SwiftUI view
    }

    nonisolated public func createAudioUnit(with componentDescription: AudioComponentDescription) throws -> AUAudioUnit {
        // Note: this is called off-main; jump to main for UI-related state
        return try DispatchQueue.main.sync {
            let au = try GoblinzExtensionAudioUnit(componentDescription: componentDescription, options: [])
            au.setupParameterTree(GoblinzExtensionParameterSpecs.createAUParameterTree())

            self.currentAU = au

            // Build UI on main after AU exists
            self.configureSwiftUIView(audioUnit: au)

            return au
        }
    }

    private func configureSwiftUIView(audioUnit: AUAudioUnit) {
        if let host = hostingController {
            host.removeFromParent()
            host.view.removeFromSuperview()
        }

        guard let tree = audioUnit.observableParameterTree else { return }

        let content = GoblinzExtensionMainView(parameterTree: tree)
        let host = HostingController(rootView: content)

        addChild(host)
        view.addSubview(host.view)
        hostingController = host

        host.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            host.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            host.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            host.view.topAnchor.constraint(equalTo: view.topAnchor),
            host.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
}
