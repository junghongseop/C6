//
//  File.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/18/26.
//

import Foundation
import PackagePlugin

@main
struct IconGenPlugin: BuildToolPlugin {
    func createBuildCommands(
        context: PluginContext,
        target: Target
    ) throws -> [Command] {
        let directory = target.directoryURL
            .appendingPathComponent("Resources/Assets.xcassets/Icons")
        
        let sets = try FileManager.default.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: nil
        )
            .filter { $0.pathExtension == "imageset" }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
        
        let names = sets.map {
            $0.deletingPathExtension().lastPathComponent
        }
        
        let output = context.pluginWorkDirectoryURL
            .appendingPathComponent("IconAssets.generated.swift")
        
        return [
            .buildCommand(
                displayName: "Generate Labcord icon assets",
                executable: try context.tool(named: "IconGenerator").url,
                arguments: [output.path] + names,
                inputFiles: [directory] + sets.map {
                    $0.appendingPathComponent("Contents.json")
                },
                outputFiles: [output]
            )
        ]
    }
}
