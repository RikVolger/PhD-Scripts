using LaTeXStrings
using Plots

function v_b(μ_L, g, ρ_L, d_e, σ_L)
"""
v_b as defined by Park, Park, Lee & Lee, 2017

"""
    Eo = g .* ρ_L .* d_e.^2 ./ σ_L
    (1 ./ 
    sqrt( f_sc(Eo).^2 .* 
            ((144 .* μ_L.^2) ./ (g.^2 .* ρ_L.^2 .* d_e.^4) .+ 
            μ_L.^(4/3) ./ (0.14425.^2 .* g.^(5/3) .* ρ_L.^(4/3) .* d_e.^3)) .+ 
        1 / (2.14 .* σ_L ./ (ρ_L .* d_e) .+ 0.505 .* g .* d_e)
    ))
end

f_sc(Eo) = 1 .+ 0.5 ./ (1 .+ exp.(log.(Eo .+ 1) ./ 0.38))

μ_L = 1e-3
g = 9.81
ρ_L = 1000

σ_L_range = range(50e-3, 72.7e-3, 3)
legend_labels = Array{String, 1}(undef, size(σ_L_range))

d_e_range = 10 .^ (range(-4, -1.5, 200))

v_b_range = zeros((size(d_e_range, 1), size(σ_L_range, 1)))

for (i, σ_L) in enumerate(σ_L_range)
    for (j, d_e) in enumerate(d_e_range)
        v_b_range[j, i] = v_b(μ_L, g, ρ_L, d_e, σ_L)
    end
    legend_labels[i] = "σ = $σ_L"
end

p1 = plot(
    d_e_range,
    v_b_range,
    size = (Plots.mm2px(130), Plots.mm2px(60)),
    xaxis = "Bubble size [m]",
    xscale = :log10,
    yaxis = "Bubble rise velocity\n[m/s]",
    yscale = :log10,
    ylim = (0.001, 1),
    title = "Rise velocity of bubbles",
    minorticks = 10,
    grid = true,
    minorgrid = true,
    bottom_margin = 5Plots.mm,
    left_margin = 5Plots.mm,
    linewidth = 3,
    # color = :lightblue3,
    legend = :bottomright,
    label = permutedims(legend_labels),
)