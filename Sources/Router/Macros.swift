//
//  Macros.swift
//  router
//
//  Created by Filip Šašala on 07/09/2024.
//

import Foundation

@attached(extension, conformances: DestinationCaseNavigable)
@attached(member, names: named(AllCasePaths), named(allCasePaths), named(_$Element))
@attached(peer, names: arbitrary)
public macro Navigable() = #externalMacro(module: "RouterMacros", type: "Navigable")

@attached(member, names: named(__navigationPath))
@attached(peer, names: named(__module_rootNavigationPath))
public macro NavigationRoot() = #externalMacro(module: "RouterMacros", type: "NavigationRoot")

@freestanding(expression)
public macro router() -> Router = #externalMacro(module: "RouterMacros", type: "NavigationRouter")
