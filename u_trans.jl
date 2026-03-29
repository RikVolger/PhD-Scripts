σ = 7.2e-2      # J / m^2
μ_L = 1.0016e-3 # Pa / s
ρ_G = 1.225     # kg / m^3
ρ_L = 997       # kg / m^3
g = 9.81        # m / s^2

u_b_small(σ, μ_L, ρ_L, g, ρ_G) = (2.25 * σ / μ_L * ((σ^3 * ρ_L) / (g * μ_L^4))^(-0.273) * (ρ_L / ρ_G)^0.03)

u_trans_Wilkinson(ρ_G, ρ_L, μ_L, σ, g) = 0.5 * u_b_small(σ, μ_L, ρ_L, g, ρ_G) * exp(-193.0 * ρ_G^(-0.61) * μ_L^(0.5) * σ^(0.11))

println("Wilkinson: ", u_trans_Wilkinson(ρ_G, ρ_L, μ_L, σ, g))

B_star = 4
ε_G_trans(B_star, σ, ρ_G, ρ_L) = 0.59*B_star^(1.5) * (σ^(0.12) * ρ_G^(0.96) / ρ_L)^(0.5)
A_star(ρ_L, ρ_G, σ) = 2.81 * ρ_L * ρ_G^(0.96) * σ^(-0.12)

u_trans_Reilly(ρ_L, ρ_G, σ, B_star) = ρ_L / ρ_G * (1 - ε_G_trans(B_star, σ, ρ_G, ρ_L)) * (B_star / A_star(ρ_L, ρ_G, σ))^(1.5)

println("Reilly: ", u_trans_Reilly(ρ_L, ρ_G, σ, B_star))

