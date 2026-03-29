# Plots of the effect of triton addition on water and glycerin solution surface tensions
# Based in assumed data in Passos, 2015. 
# The data for glycerin solution was missing from their table and 
# was assumed the same as the water data. This turned out to be not the case.

water_surface_tension = [72, 59, 45, 32, 32]
glycerin_surface_tension = [68, 0, 57, 42, 31]

using StatsPlots
triton = [0, 0.02, 0.06, 0.20, 1.00]
p = groupedbar([water_surface_tension glycerin_surface_tension], 
                bar_position = :dodge, 
                bar_width=0.7, 
                labels=["Water" "Glycerin (70% w/w)"], 
                xticks=(1:5, string.(triton)));
ylabel!("Surface tension, σ (mN/m)");
xlabel!("Triton X-100 concentration (g/L)");
title!("Dependence of surface tension on\nsurfactant concentration (WRONG)");
savefig(p, "triton_sigma.png");
display(p)
