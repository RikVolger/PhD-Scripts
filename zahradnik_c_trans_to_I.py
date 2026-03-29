import sys
from matplotlib import pyplot as plt
import numpy as np

electrolytes = [
    {
        "name": "MgSO4",
        "c_trans": 0.036,
        "species": [{
            "name": "Mg2+",
            "charge": 2,
            "stoic": 1
        }, {
            "name": "SO42-",
            "charge": -2,
            "stoic": 1
        }]
    }, {
        "name": "BaCl2",
        "c_trans": 0.037,
        "species": [{
            "name": "Ba2+",
            "charge": 2,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 2
        }]
    }, {
        "name": "Na2SO4",
        "c_trans": 0.051,
        "species": [{
            "name": "Na+",
            "charge": 1,
            "stoic": 2
        }, {
            "name": "SO42-",
            "charge": -2,
            "stoic": 1
        }]
    }, {
        "name": "CuCl2",
        "c_trans": 0.056,
        "species": [{
            "name": "Cu2+",
            "charge": 2,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 2
        }]
    }, {
        "name": "NaOH",
        "c_trans": 0.084,
        "species": [{
            "name": "Na+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "OH-",
            "charge": -1,
            "stoic": 1
        }]
    }, {
        "name": "NaCl",
        "c_trans": 0.145,
        "species": [{
            "name": "Na+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 1
        }]
    }, {
        "name": "KCl",
        "c_trans": 0.202,
        "species": [{
            "name": "K+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 1
        }]
    }, {
        "name": "KI",
        "c_trans": 0.308,
        "species": [{
            "name": "K+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "I-",
            "charge": -1,
            "stoic": 1
        }]
    }, {
        "name": "MgSO4_Lessard",
        "c_trans": 0.032,
        "species": [{
            "name": "Mg2+",
            "charge": 2,
            "stoic": 1
        }, {
            "name": "SO42-",
            "charge": -2,
            "stoic": 1
        }]
    }, {
        "name": "Na2SO4_Lessard",
        "c_trans": 0.061,
        "species": [{
            "name": "Na+",
            "charge": 1,
            "stoic": 2
        }, {
            "name": "SO42-",
            "charge": -2,
            "stoic": 1
        }]
    }, {
        "name": "CuCl2_Lessard",
        "c_trans": 0.055,
        "species": [{
            "name": "Cu2+",
            "charge": 2,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 2
        }]
    }, {
        "name": "NaCl_Lessard",
        "c_trans": 0.175,
        "species": [{
            "name": "Na+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 1
        }]
    }, {
        "name": "KCl_Lessard",
        "c_trans": 0.230,
        "species": [{
            "name": "K+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "Cl-",
            "charge": -1,
            "stoic": 1
        }]
    }, {
        "name": "KI_Lessard",
        "c_trans": 0.620,
        "species": [{
            "name": "K+",
            "charge": 1,
            "stoic": 1
        }, {
            "name": "I-",
            "charge": -1,
            "stoic": 1
        }]
    }
]

ionic_transitions = {}

print("\nTransitionn concentrations converted to ionic strength of the solution:")
for electrolyte in electrolytes:
    I = 0
    for specie in electrolyte["species"]:
        specie_conc = electrolyte["c_trans"] * specie["stoic"]
        I += specie_conc * specie["charge"]**2
    ionic_transitions[electrolyte["name"]] = I
    print(f"{electrolyte['name']}:\t{I}")

print("\nMean and std of ionic strength transitions:")
print(np.mean(list(ionic_transitions.values())))
print(np.std(list(ionic_transitions.values())))

print(sys.prefix)
print(sys.executable)

plt.barh(list(ionic_transitions.keys()), list(ionic_transitions.values()))
plt.tight_layout()
plt.show()
