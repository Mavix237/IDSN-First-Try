//
//  RingImmersiveView.swift
//

import SwiftUI
import RealityKit

struct RingImmersiveView: View {

    private let ringData: [(color: UIColor, position: SIMD3<Float>, radius: Float)] = {
        let numberOfSpheres = 8
        let ringRadius: Float = 1.2
        let ringHeight: Float = 0.8
        let sphereRadius: Float = 0.08

        let colors: [UIColor] = [
            .systemBlue, .systemPurple, .systemPink,
            .systemOrange, .systemYellow, .systemGreen,
            .systemCyan, .systemIndigo
        ]

        return (0..<numberOfSpheres).map { i in
            let angle = (Float(i) / Float(numberOfSpheres)) * 2 * Float.pi
            let x = ringRadius * sin(angle)
            let z = ringRadius * cos(angle)
            return (colors[i], SIMD3<Float>(x, ringHeight, z), sphereRadius)
        }
    }()

    var body: some View {
        RealityView { content in
            for sphere in ringData {
                var mat = UnlitMaterial()
                mat.color = .init(tint: sphere.color)

                let entity = ModelEntity(
                    mesh: .generateSphere(radius: sphere.radius),
                    materials: [mat]
                )
                entity.position = sphere.position
                entity.components.set(CollisionComponent(shapes: [.generateSphere(radius: sphere.radius)]))
                entity.components.set(InputTargetComponent())
                content.add(entity)
            }
        }
    }
}

#Preview(immersionStyle: .progressive) {
    RingImmersiveView()
        .environment(AppModel())
}
