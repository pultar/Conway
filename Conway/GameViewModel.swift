//
//  GameViewModel.swift
//  Conway
//
//  Created by Felix Pultar on 28.11.2025.
//

import Foundation

@Observable
class GameViewModel {
    var conway = Conway(random: 80, aliveProbability: 0.3)
    var isPlaying = false
    var generation = 0
    var interval: Double = 0.1
    var speed: Double = 10 {
        didSet {
            interval = 1.0 / speed
        }
    }
    
    func step() {
        conway.nextIteration()
        generation += 1
    }
    
    func randomize() {
        conway = Conway(random: conway.grid.count, aliveProbability: 0.3)
        generation = 0
    }
    
    func clear() {
        conway = Conway(size: conway.grid.count)
        generation = 0
    }
}
