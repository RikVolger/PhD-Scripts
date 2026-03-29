using Plots
using LaTeXStrings

D_H_star(D_H, σ, g, ρ_L, ρ_g) = D_H / sqrt(σ / (g * (ρ_L - ρ_g)))
D_H_star_critical = 52

D_H_range = 0.10:0.02:0.26

σ_min = 0.015
σ_max = 0.100
σ_range = σ_min:0.001:σ_max

ρ_L = 997
ρ_g = 1.23
g = 9.81

results = zeros(size(D_H_range, 1), size(σ_range, 1))

i = 1

for D_H in D_H_range
    j = 1
    for σ in σ_range
        results[i, j] = D_H_star(D_H, σ, g, ρ_L, ρ_g)
        j += 1
    end
    i += 1
end

plot(σ_range, permutedims(results, (2, 1)), label=reshape(D_H_range, 1, :))
plot!([σ_min, σ_max], [D_H_star_critical, D_H_star_critical], label=L"D_{H,critical}^{*}")