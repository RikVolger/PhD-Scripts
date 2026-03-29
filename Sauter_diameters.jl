# sauter diameters following Kazakis, 2008
# https://doi.org/10.1016/J.CEJ.2007.04.040
d_p = 40e-6     # pore size [m]
d_s = 4.5e-2    # sparger diameter [m]


b = [0.58, -1.7, 0.1, 1.8, 1.7, 0.2]

We(ρ_L, U_gs, d_s, σ_L) = ρ_L * U_gs^2 * d_s / σ_L
Re(ρ_L, U_gs, d_s, μ_eff) = ρ_L * U_gs * d_s / μ_eff
Fr(U_gs, d_s, g) = U_gs^2 / (d_s * g)

function d_32(d_s, b, ρ_L, U_gs, μ_eff, σ_L, g)
    Weber = We(ρ_L, U_gs, d_s, σ_L)
    Reynolds = Re(ρ_L, U_gs, d_s, μ_eff)
    Froude = Fr(U_gs, d_s, g)
    return d_s * b[1] * (Weber^b[2] * Reynolds^b[3] * Froude^b[4] * (d_p / d_s)^b[5])^b[6]
end


