using Plots
using LaTeXStrings

"""
    viscosity(w_g, T)

Calculate the viscosity of a glycerol-water solution
w_g is the weight fraction of glycerol in solution [0.00 - 1.00]
T is the temperature of the solution [0 - 100]

Julia version of matlab script by Andreas Volk:
http://www.met.reading.ac.uk/~sws04cdw/densityViscosityWaterGlycerolSolution.m

http://www.met.reading.ac.uk/~sws04cdw/viscosity_calc.html

From their matlab script:
%rho_GlySol calculates the density of aqueous glycerol solutions based on
%measured data of [1] and [2]. As [1] only covers temperatures in the range
%15-30 degC, the accuracy of <0.07% can only be proven for these temperatures.
%However, it is assumed that the calculation also gives a good approximation 
%of the densitiy for temperatures in the range 0-100�C.
%
%    [1] L. Bosart and A. Snoddy, Industrial & Engineering Chemistry 20, 
%        1377 (1928).
%    [2] P. Linstrom and W. Mallard, NIST standard reference
%        database (2005).
%    [3] N.S. Cheng, Industrial & engineering chemistry research 47(9),
%        3285�3288 (2008)

Author: Rik Volger, April 2023
r.volger[at]tudelft.nl

"""
function viscosity(w_g, T)

    if !isa(T, Number) || any(T < 0) || any(T > 100)
        error("T must be a number in the range 0-100")
    end

    if !isa(w_g, Number) || any(w_g < 0) || any(w_g > 1)
        error("w_g must be a number in the range 0-1")
    end
    
    # contraction (distorted sine approximation fitted to data of [1])
    c = 1.78E-6*T.^2 - 1.82E-4*T + 1.41E-2
    contraction = 1 + (c .* sin((w_g).^1.31 .* pi).^0.81)

    # density of pure water (fitted to data of [2])
    rho_w = (1 - abs((T - 3.98) ./ 615).^1.71).*1000 

    # density of pure glycerol (fitted to data of [1])
    rho_g = 1273 - T*0.612 

    # density of specific ww solution glycerol
    rho_s = contraction .* (rho_w + (rho_g - rho_w) ./ (1 + rho_g ./ rho_w .* 
            (1 ./ w_g - 1)))

    # empirical formulas for dynamic viscosities of water and glycerol [3]
    mu_w = 0.001 * 1.790 * exp((-1230 - T) * T / (36100 + 360 * T))  # Ns/m^2, [3] equation (21)
    mu_g = 0.001 * 12100 * exp((-1233 + T) * T / (9900 + 70 * T))    # Ns/m^2, [3] equation (22)

    # empirical formulas for dynamic viscosities of water-glycerol mixtures [3]
    a = 0.705 - 0.0017 * T                                 #[3] equation (12)
    b = (4.9 + 0.036*T) * a^2.5                            #[3] equation (13)
    alpha = 1 - w_g + (a * b * w_g * (1 - w_g)) / (a * w_g + b * (1 - w_g))  #[3] equation (11)
    A = log(mu_w / mu_g)                                 #Note this is NATURAL LOG (ln), not base 10.
    mu_s = mu_g * exp(A * alpha)                           #Ns/m^2, [3] equation (6)
    
    return mu_s
end

w_g_range = unique([0:0.001:0.1; 0.1:0.01:1])
T = 20

mu_range = zeros(size(w_g_range))

for (i, w_g) in enumerate(w_g_range)
    mu_range[i] = viscosity(w_g, T)
end

p1 = plot(
    w_g_range,
    mu_range,
    size = (Plots.mm2px(130), Plots.mm2px(60)),
    xaxis = "Mass fraction glycerol [-]",
    yaxis = L"μ\ [Ns/m^2]",
    title = "Dynamic viscosity (μ)\nof glycerol-water mixture",
    bottom_margin = 5Plots.mm,
    linewidth = 3,
    color = :lightblue3,
    legend = false
)

lens!(
    [0, 0.8], 
    [1e-3, 40e-3], 
    inset = (1, bbox(0.18, 0.17, 0.4, 0.6, :top, :left)),
    bg_inside = :grey94
)

display(p1)

@assert abs(viscosity(0.012475, 20) - 0.0010355) <= 1e-7 "Fail at 0.012475 glycerol"
@assert abs(viscosity(0.55815, 20) - 0.0083650) <= 1e-6  "Fail at 0.55815 glycerol"
@assert abs(viscosity(0.99215, 20) - 1.1903) <= 1e-4     "Fail at 0.99215 glycerol"
