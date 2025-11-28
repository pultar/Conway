//
//  Conway.swift
//  Conway
//
//  Created by Felix Pultar on 28.11.2025.
//

import Foundation

struct Conway {
    var grid: [[Int]]
    
    init(grid: Array<Array<Int>>) {
        assert(grid.count == grid[0].count)
        self.grid = grid
    }
    
    init(size: Int) {
        let empty = Array(repeating: Array(repeating: 0, count: size), count: size)
        self.init(grid: empty)
    }
    
    init(random size: Int, aliveProbability: Double = 0.25) {
        var grid = Array(repeating: Array(repeating: 0, count: size), count: size)
        for r in 0..<size {
            for c in 0..<size {
                if Double.random(in: 0..<1) < aliveProbability {
                    grid[r][c] = 1
                }
            }
        }
        self.init(grid: grid)
    }
    
    func isAlive(row: Int, col: Int) -> Bool {
        self.grid[row][col] == 1
    }
    
    mutating func nextIteration() {
        var newGrid = Array(repeating: Array(repeating: 0, count: grid.count), count: grid.count)
        for r in 0..<self.grid.count {
            for c in 0..<self.grid[0].count {
                newGrid[r][c] = nextValue(row: r, col: c)
            }
        }
        self.grid = newGrid
    }
    
    private func nextValue(row: Int, col: Int) -> Int {
        let alive = isAlive(row: row, col: col)
        let neighbors = calcNumAliveNeighbors(row: row, col: col)
        
        if (alive && (neighbors == 2 || neighbors == 3)) || (!alive && neighbors == 3) {
            return 1
        } else {
            return 0
        }
    }
    
    private func calcNumAliveNeighbors(row: Int, col: Int) -> Int {
        var numNeighbors = 0
        if (row - 1) >= 0 {
            numNeighbors += self.grid[row - 1][col]
        }
        if (row + 1) < self.grid.count {
            numNeighbors += self.grid[row + 1][col]
        }
        if (col - 1) >= 0 {
            numNeighbors += self.grid[row][col - 1]
        }
        if (col + 1) < self.grid[0].count {
            numNeighbors += self.grid[row][col + 1]
        }
        if (row - 1) >= 0 && (col - 1) >= 0 {
            numNeighbors += self.grid[row - 1][col - 1]
        }
        if (row - 1) >= 0 && (col + 1) < self.grid[0].count {
            numNeighbors += self.grid[row - 1][col + 1]
        }
        if (row + 1) < self.grid.count && (col - 1) >= 0 {
            numNeighbors += self.grid[row + 1][col - 1]
        }
        if (row + 1) < self.grid.count && (col + 1) < self.grid[0].count {
            numNeighbors += self.grid[row + 1][col + 1]
        }
        return numNeighbors
    }
    
}
