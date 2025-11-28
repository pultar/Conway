//
//  ContentView.swift
//  Conway
//
//  Created by Felix Pultar on 28.11.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var vm = GameViewModel()
    var body: some View {
        VStack {
            Canvas { context, size in
                context.fill(Path(CGRect(origin: .zero, size: size)), with: .color(.white))
                let gridSize = vm.conway.grid.count
                let cellSize = min(size.width, size.height) / CGFloat(gridSize)
                for row in 0..<gridSize {
                    for col in 0..<gridSize {
                        if vm.conway.isAlive(row: row, col: col) {
                            let gap: CGFloat = 1
                            let rect = CGRect(x: CGFloat(col) * cellSize + gap / 2,
                                              y: CGFloat(row) * cellSize + gap / 2,
                                              width: cellSize - gap,
                                              height: cellSize - gap)
                            context.fill(Path(rect), with: .color(.black))
                        }
                    }
                }
            }
            .aspectRatio(1, contentMode: .fit)
            .padding()
            
            HStack(spacing: 30) {
                Button(vm.isPlaying ? "Pause" : "Play") {
                    vm.isPlaying.toggle()
                }
                
                Button("Random") { vm.randomize() }
                Button("Clear") { vm.clear() }
                
                Text("Generation: \(vm.generation)")
                
                Slider(value: $vm.speed, in: 1...60, step: 1)
                    .frame(width: 200)
                Text("\(Int(vm.speed)) generations/s")
            }
            .padding()
        }
        .task(id: vm.isPlaying) {
            guard vm.isPlaying else { return }
            
            while vm.isPlaying {
                vm.step()
                try? await Task.sleep(nanoseconds: UInt64(vm.interval * 1_000_000_000))
            }
        }
    }
}

#Preview {
    ContentView()
}
