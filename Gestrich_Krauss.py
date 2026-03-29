# using the Gestrich and Krauss relation (1975) for interfacial area
# Besagni (2017) achieved merely 0-values (wrong order magnitude) with their relation. 
# I doubt that those would come out. Time for investigation.
import pandas as pd
# import numpy as np
from matplotlib import pyplot as plt

df = pd.read_excel("./Besagni_fluids.xlsx")

print(df.head())

def Gestrich(AR, rho_L, sigma, mu_L, holdup, g=9.81):
    return 26 * AR**(-0.3) * (rho_L * sigma**3 / (g * mu_L**4))**(-0.03) * holdup

holdup_v = [.1, .2, .3]
AR = 12.5
# set holdup to .2 for all calculations. Not quite right, but most fluids pass through there.
# holdup = .2
for holdup in holdup_v:
    a = Gestrich(AR, df['rho_L'].to_numpy(), df['sigma'].to_numpy(), df['mu_L'].to_numpy()*1e-3, holdup)
    # convert to mm
    a *= .1
    # a = 1/a
    plt.plot(a, label=f"{holdup}")
# plt.ylim(0, 0.001)  
plt.legend()
plt.show()

# conclusions:
# The values coming from the Gestrich relation are (I believe) in cm2/cm3.
# If these values are converted using a factor 10, values in the right order magnitude pop up.
# If the values are converted with factor 1000, values are waaayy too low.
