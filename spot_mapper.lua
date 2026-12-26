-- Sovereigns Spot Mapper 1.3 | standalone, Auto Seal combat retreat
local EXPECTED={"AGUMON","AIRDRAMON","ANGEMON","ANGEWOMON","ANKYLOMON","ANTYLAMON","ASTAMON","BAOHUCKMON","BARBAMONX","BEELZEMONX","BELPHEMONSLEEPMODE","BETAMON","BIRDRAMON","BLACKGARURUMON","BLACKGREYMON","BLACKMETALGREYMON","CHIRINMON","CRESCEMON","CYBERDRAMON","DEVIDRAMON","DOKUGUMON","DYNASMON","ELECMON","EXVEEMON","GABUMON","GALLANTMONX","GAOGAMON","GAOMON","GARGOMON","GARUDAMON","GATOMON","GIGASEADRAMON","GINRYUMON","GOMAMON","GRANDISKUWAGAMON","GRANKUWAGAMON","GRAPLEOMON","GROWLMON","GUILMON","GULFMON","HACKMON","HISYARYUMON","HOUOUMON","IKKAKUMON","IMPMON","KABUTERIMON","KODOKUGUMON","KUDAMON","LEKISMON","LEOMON","LEOPARDMONX","LOPMON","LUNAMON","MACHGAOGAMON","MAGNAANGEMON","MAGNADRAMON","MAGNAMONX","MEGADRAMON","MEGAKABUTERIMON","MEGASEADRAMON","MEGIDRAMONX","MEPHISTOMON","METALGARURUMONX","METALGREYMON","METALSEADRAMON","OPHANIMON","OURYUMON","PAILDRAMON","PORCUPAMON","RAPIDMON","REPPAMON","SEADRAMON","SERAPHIMON","SHADOWWEREGARURUMON","SHAKKOUMON","SILPHYMON","SLEIPMONX","STINGMON","STRIKEDRAMON","TENTOMON","TERRIERMON","TURUIEMON","VEEMON","WARGREYMONX","WEREGARURUMON","WIZARDMON","WORMMON","ZUDOMON"}
local EXPECTED_REGIONS={
 AGUMON={SILENTFOREST=true,SILVERLAKE=true},
 AIRDRAMON={SUNSCORCHDESERT=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 ANGEMON={VERDANDISERVER=true},
 ANGEWOMON={VERDANDISERVER=true},
 ANKYLOMON={VERDANDISERVER=true},
 ANTYLAMON={FROSTVEIL=true,SKYREACHHIGHLANDS=true,EMBERPEAKS=true,VERDANDISERVER=true},
 ASTAMON={VERDANDISERVER=true},
 BAOHUCKMON={SUNSCORCHDESERT=true,SAKURAVALE=true},
 BARBAMONX={VERDANDISERVER=true,VERDANDIDEPTHS=true},
 BEELZEMONX={VERDANDISERVER=true},
 BELPHEMONSLEEPMODE={VERDANDISERVER=true},
 BETAMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 BIRDRAMON={VERDANDISERVER=true},
 BLACKGARURUMON={SUNSCORCHDESERT=true,SKYREACHHIGHLANDS=true},
 BLACKGREYMON={SUNSCORCHDESERT=true,EMERALDJUNGLE=true},
 BLACKMETALGREYMON={FROSTVEIL=true,EMBERPEAKS=true,VERDANDISERVER=true,VERDANDIDEPTHS=true},
 CHIRINMON={FROSTVEIL=true},
 CRESCEMON={FROSTVEIL=true,SKYREACHHIGHLANDS=true,EMBERPEAKS=true,VERDANDISERVER=true},
 CYBERDRAMON={VERDANDISERVER=true},
 DEVIDRAMON={VERDANDISERVER=true},
 DOKUGUMON={VERDANDISERVER=true,VERDANDIDEPTHS=true},
 DYNASMON={VERDANDISERVER=true},
 ELECMON={SILENTFOREST=true,SILVERLAKE=true,SAKURAVALE=true},
 EXVEEMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 GABUMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 GALLANTMONX={VERDANDISERVER=true},
 GAOGAMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 GAOMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 GARGOMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 GARUDAMON={VERDANDISERVER=true},
 GATOMON={VERDANDISERVER=true},
 GIGASEADRAMON={VERDANDIDEPTHS=true},
 GINRYUMON={VERDANDISERVER=true},
 GOMAMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 GRANDISKUWAGAMON={VERDANDIDEPTHS=true},
 GRANKUWAGAMON={VERDANDISERVER=true,VERDANDIDEPTHS=true},
 GRAPLEOMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true},
 GROWLMON={SUNSCORCHDESERT=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 GUILMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true,SAKURAVALE=true},
 GULFMON={VERDANDISERVER=true},
 HACKMON={SILENTFOREST=true,SILVERLAKE=true},
 HISYARYUMON={VERDANDISERVER=true},
 HOUOUMON={VERDANDISERVER=true},
 IKKAKUMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,EMERALDJUNGLE=true},
 IMPMON={SILENTFOREST=true,SILVERLAKE=true},
 KABUTERIMON={SUNSCORCHDESERT=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 KODOKUGUMON={SILENTFOREST=true,VERDANDIDEPTHS=true},
 KUDAMON={SILENTFOREST=true,SILVERLAKE=true},
 LEKISMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,SAKURAVALE=true},
 LEOMON={SUNSCORCHDESERT=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 LEOPARDMONX={VERDANDISERVER=true},
 LOPMON={SILENTFOREST=true,SILVERLAKE=true,SAKURAVALE=true},
 LUNAMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true,SAKURAVALE=true},
 MACHGAOGAMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true},
 MAGNAANGEMON={VERDANDISERVER=true},
 MAGNADRAMON={VERDANDISERVER=true},
 MAGNAMONX={VERDANDISERVER=true},
 MEGADRAMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true,VERDANDISERVER=true,VERDANDIDEPTHS=true},
 MEGAKABUTERIMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true,VERDANDISERVER=true},
 MEGASEADRAMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true,VERDANDISERVER=true},
 MEGIDRAMONX={VERDANDISERVER=true,VERDANDIDEPTHS=true},
 MEPHISTOMON={VERDANDISERVER=true},
 METALGARURUMONX={VERDANDISERVER=true,VERDANDIDEPTHS=true},
 METALGREYMON={FROSTVEIL=true,SKYREACHHIGHLANDS=true,EMBERPEAKS=true},
 METALSEADRAMON={VERDANDIDEPTHS=true},
 OPHANIMON={VERDANDISERVER=true},
 OURYUMON={VERDANDISERVER=true},
 PAILDRAMON={FROSTVEIL=true,EMERALDJUNGLE=true,EMBERPEAKS=true},
 PORCUPAMON={VERDANDISERVER=true},
 RAPIDMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true},
 REPPAMON={SUNSCORCHDESERT=true},
 SEADRAMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,EMERALDJUNGLE=true},
 SERAPHIMON={VERDANDISERVER=true},
 SHADOWWEREGARURUMON={FROSTVEIL=true,EMBERPEAKS=true,VERDANDISERVER=true},
 SHAKKOUMON={VERDANDISERVER=true},
 SILPHYMON={VERDANDISERVER=true},
 SLEIPMONX={VERDANDISERVER=true},
 STINGMON={SUNSCORCHDESERT=true,MIRRORLAKE=true,EMERALDJUNGLE=true,VERDANDISERVER=true},
 STRIKEDRAMON={VERDANDISERVER=true},
 TENTOMON={SILENTFOREST=true,SILVERLAKE=true,SAKURAVALE=true},
 TERRIERMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 TURUIEMON={SUNSCORCHDESERT=true,SAKURAVALE=true,EMERALDJUNGLE=true},
 VEEMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 WARGREYMONX={VERDANDISERVER=true},
 WEREGARURUMON={FROSTVEIL=true,SKYREACHHIGHLANDS=true},
 WIZARDMON={VERDANDISERVER=true},
 WORMMON={SILENTFOREST=true,SILVERLAKE=true,MIRRORLAKE=true},
 ZUDOMON={FROSTVEIL=true,EMERALDJUNGLE=true,SKYREACHHIGHLANDS=true,VERDANDISERVER=true},
}
local SEED_CENTERS=[=[
SPOT | AGUMON | SILENTFOREST | -1007.04 | 22.72 | 3173.18 | 3 | 35.90 | PISO_OK | SEAL
SPOT | AGUMON | SILENTFOREST | -452.80 | 36.49 | 3704.75 | 4 | 35.49 | SEM_PISO | SEAL
SPOT | AGUMON | SILENTFOREST | -964.10 | 22.85 | 3202.04 | 1 | 0.00 | PISO_OK | SEAL
SPOT | AGUMON | SILVERLAKE | -186.33 | 31.84 | 3795.34 | 3 | 19.20 | SEM_PISO | SEAL
SPOT | AGUMON | SILVERLAKE | 378.36 | 21.15 | 3334.44 | 3 | 10.90 | PISO_OK | SEAL
SPOT | AIRDRAMON | SUNSCORCHDESERT | 1930.56 | 32.92 | 2865.00 | 7 | 42.52 | SEM_PISO | SEAL
SPOT | ANKYLOMON | VERDANDISERVER | -16396.53 | 20.00 | 196.67 | 2 | 25.21 | SEM_PISO | SEAL
SPOT | ANKYLOMON | VERDANDISERVER | -16448.90 | 6.00 | 168.85 | 2 | 38.89 | PISO_OK | SEAL
SPOT | ANTYLAMON | VERDANDISERVER | -15288.34 | 24.14 | 69.77 | 2 | 33.85 | PISO_OK | SEAL
SPOT | ANTYLAMON | VERDANDISERVER | -15289.87 | 35.26 | 119.76 | 7 | 43.90 | SEM_PISO | SEAL
SPOT | ANTYLAMON | VERDANDISERVER | -15348.03 | 24.00 | 93.19 | 2 | 19.37 | PISO_OK | SEAL
SPOT | ANTYLAMON | VERDANDISERVER | -15355.73 | 24.00 | 147.44 | 1 | 0.00 | PISO_OK | SEAL
SPOT | BAOHUCKMON | SUNSCORCHDESERT | 2508.28 | 12.47 | 2824.87 | 7 | 39.28 | SEM_PISO | SEAL
SPOT | BAOHUCKMON | SUNSCORCHDESERT | 3383.90 | 103.02 | 2061.92 | 7 | 37.80 | SEM_PISO | SEAL
SPOT | BARBAMONX | VERDANDIDEPTHS | -17081.89 | -97.66 | -826.82 | 1 | 0.00 | PISO_OK | SEAL
SPOT | BARBAMONX | VERDANDIDEPTHS | -17094.58 | -100.71 | -881.27 | 5 | 30.85 | PISO_OK | SEAL
SPOT | BETAMON | MIRRORLAKE | -469.50 | 17.04 | 1743.60 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | BETAMON | MIRRORLAKE | -484.68 | 16.27 | 1692.62 | 7 | 37.56 | SEM_PISO | SEAL
SPOT | BETAMON | MIRRORLAKE | -531.20 | 16.47 | 1713.13 | 1 | 0.00 | PISO_OK | SEAL
SPOT | BETAMON | MIRRORLAKE | -737.59 | 22.43 | 1687.74 | 7 | 38.00 | SEM_PISO | SEAL
SPOT | BETAMON | SILENTFOREST | 377.12 | 52.00 | 2981.44 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | BETAMON | SILENTFOREST | 388.18 | 33.09 | 2965.33 | 3 | 26.14 | SEM_PISO | SEAL
SPOT | BETAMON | SILVERLAKE | 195.35 | 18.12 | 4439.93 | 3 | 14.28 | SEM_PISO | SEAL
SPOT | BETAMON | SILVERLAKE | 60.14 | 39.17 | 4347.97 | 3 | 13.36 | SEM_PISO | SEAL
SPOT | BLACKGREYMON | SUNSCORCHDESERT | 3397.74 | 21.23 | 1938.83 | 8 | 41.22 | SEM_PISO | SEAL
SPOT | BLACKGREYMON | SUNSCORCHDESERT | 3697.41 | 39.06 | 1906.51 | 7 | 37.64 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | EMBERPEAKS | 1228.56 | 44.10 | -4229.76 | 5 | 29.78 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | EMBERPEAKS | 1239.30 | 12.91 | -4346.57 | 7 | 36.70 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -15051.97 | 50.15 | -751.18 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -15093.95 | 34.52 | -786.95 | 1 | 0.00 | PISO_OK | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -15127.46 | 17.19 | -721.86 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -15141.09 | 18.06 | -771.18 | 1 | 0.00 | PISO_OK | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -15829.76 | 141.92 | -634.53 | 3 | 26.99 | PISO_OK | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -16385.16 | 17.01 | 201.53 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -16450.84 | 13.01 | 128.48 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | BLACKMETALGREYMON | VERDANDISERVER | -16767.48 | 25.40 | -1126.03 | 5 | 38.38 | PISO_OK | SEAL
SPOT | CRESCEMON | FROSTVEIL | -3793.34 | 79.39 | -1440.73 | 7 | 35.82 | SEM_PISO | SEAL
SPOT | CRESCEMON | SKYREACHHIGHLANDS | 625.43 | 128.70 | -2404.66 | 7 | 44.60 | PISO_OK | SEAL
SPOT | CRESCEMON | SKYREACHHIGHLANDS | 848.98 | 122.79 | -2556.00 | 7 | 27.69 | SEM_PISO | SEAL
SPOT | CRESCEMON | VERDANDISERVER | -15575.59 | 16.73 | 243.32 | 3 | 27.46 | PISO_OK | SEAL
SPOT | CRESCEMON | VERDANDISERVER | -15598.16 | 17.49 | 196.73 | 4 | 33.05 | PISO_OK | SEAL
SPOT | CRESCEMON | VERDANDISERVER | -15628.82 | 18.63 | 242.39 | 1 | 0.00 | PISO_OK | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15053.96 | 53.14 | -752.43 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15067.23 | 34.12 | -748.78 | 1 | 0.00 | PISO_OK | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15083.88 | 52.47 | -807.30 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15134.42 | 24.54 | -1115.96 | 1 | 0.00 | PISO_OK | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15135.31 | 20.68 | -732.19 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15165.86 | 23.33 | -1155.51 | 4 | 37.49 | PISO_OK | SEAL
SPOT | CYBERDRAMON | VERDANDISERVER | -15225.01 | 41.59 | -1091.23 | 1 | 0.00 | PISO_OK | SEAL
SPOT | DYNASMON | VERDANDISERVER | -15814.21 | 150.09 | -620.02 | 5 | 27.67 | SEM_PISO | SEAL
SPOT | ELECMON | SILENTFOREST | -170.14 | 23.92 | 3081.16 | 3 | 37.34 | SEM_PISO | SEAL
SPOT | EXVEEMON | EMERALDJUNGLE | 2900.33 | 4.00 | -1110.45 | 7 | 35.59 | PISO_OK | SEAL
SPOT | EXVEEMON | EMERALDJUNGLE | 3442.21 | 24.90 | -1926.92 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | EXVEEMON | EMERALDJUNGLE | 3461.13 | 32.04 | -1978.49 | 6 | 39.19 | SEM_PISO | SEAL
SPOT | EXVEEMON | SAKURAVALE | -2740.32 | 86.10 | -457.65 | 6 | 42.50 | PISO_OK | SEAL
SPOT | EXVEEMON | SAKURAVALE | -2777.60 | 90.63 | -395.67 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | EXVEEMON | SAKURAVALE | -2784.00 | 90.63 | -489.08 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | GABUMON | MIRRORLAKE | -175.47 | 13.20 | 1688.55 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | GABUMON | MIRRORLAKE | -175.57 | 16.53 | 1642.50 | 7 | 37.13 | SEM_PISO | SEAL
SPOT | GABUMON | SILENTFOREST | -449.82 | 11.28 | 1609.79 | 4 | 22.66 | PISO_OK | SEAL
SPOT | GABUMON | SILENTFOREST | 1053.13 | 32.23 | 3304.98 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | GABUMON | SILENTFOREST | 997.23 | 21.57 | 3328.59 | 4 | 37.71 | PISO_OK | SEAL
SPOT | GABUMON | SILVERLAKE | -188.57 | 29.40 | 3637.04 | 3 | 15.76 | SEM_PISO | SEAL
SPOT | GABUMON | SILVERLAKE | 567.32 | 63.64 | 3587.32 | 3 | 18.41 | SEM_PISO | SEAL
SPOT | GABUMON | SILVERLAKE | 580.30 | 27.78 | 3613.91 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GALLANTMONX | VERDANDISERVER | -15824.59 | 153.46 | -620.37 | 5 | 30.06 | SEM_PISO | SEAL
SPOT | GAOGAMON | SUNSCORCHDESERT | 2048.68 | 19.56 | 2650.66 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GAOGAMON | SUNSCORCHDESERT | 2098.02 | 21.25 | 2645.64 | 6 | 42.41 | PISO_OK | SEAL
SPOT | GAOMON | SILENTFOREST | -369.29 | 18.44 | 1798.59 | 4 | 35.70 | SEM_PISO | SEAL
SPOT | GAOMON | SILENTFOREST | -387.21 | 16.03 | 1846.79 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GAOMON | SILENTFOREST | -535.16 | 20.07 | 2988.11 | 4 | 36.68 | SEM_PISO | SEAL
SPOT | GAOMON | SILENTFOREST | 63.72 | 20.25 | 2800.61 | 3 | 32.72 | SEM_PISO | SEAL
SPOT | GARGOMON | SUNSCORCHDESERT | 1961.04 | 24.39 | 690.54 | 7 | 39.44 | SEM_PISO | SEAL
SPOT | GARGOMON | SUNSCORCHDESERT | 2089.55 | 19.69 | 808.94 | 7 | 37.26 | SEM_PISO | SEAL
SPOT | GATOMON | VERDANDISERVER | -16368.19 | 8.00 | 159.42 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GATOMON | VERDANDISERVER | -16436.05 | 9.83 | 152.73 | 3 | 34.48 | SEM_PISO | SEAL
SPOT | GIGASEADRAMON | VERDANDIDEPTHS | -15939.18 | -116.75 | -383.43 | 2 | 26.19 | PISO_OK | SEAL
SPOT | GIGASEADRAMON | VERDANDIDEPTHS | -15958.56 | -118.83 | -329.94 | 5 | 43.82 | PISO_OK | SEAL
SPOT | GINRYUMON | VERDANDISERVER | -15437.87 | 24.00 | -62.59 | 3 | 34.39 | PISO_OK | SEAL
SPOT | GINRYUMON | VERDANDISERVER | -15479.45 | 22.00 | -120.40 | 3 | 38.49 | PISO_OK | SEAL
SPOT | GINRYUMON | VERDANDISERVER | -15517.53 | 24.00 | -83.78 | 3 | 30.41 | PISO_OK | SEAL
SPOT | GOMAMON | SILVERLAKE | 852.07 | 20.54 | 4185.13 | 3 | 28.97 | PISO_OK | SEAL
SPOT | GRANKUWAGAMON | VERDANDISERVER | -16425.50 | 6.00 | 164.46 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GRANKUWAGAMON | VERDANDISERVER | -16437.64 | 16.31 | 119.65 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | GRAPLEOMON | SKYREACHHIGHLANDS | 1081.82 | 162.10 | -2006.77 | 7 | 38.65 | SEM_PISO | SEAL
SPOT | GRAPLEOMON | SKYREACHHIGHLANDS | 282.41 | 76.14 | -2146.89 | 7 | 32.58 | PISO_OK | SEAL
SPOT | GRAPLEOMON | SKYREACHHIGHLANDS | 600.03 | 102.31 | -2170.31 | 7 | 38.02 | SEM_PISO | SEAL
SPOT | GROWLMON | EMERALDJUNGLE | 3034.62 | 3.10 | -1142.30 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GROWLMON | EMERALDJUNGLE | 3072.51 | 14.86 | -1110.72 | 7 | 36.57 | SEM_PISO | SEAL
SPOT | GROWLMON | EMERALDJUNGLE | 3103.90 | 24.95 | -1560.95 | 7 | 41.99 | PISO_OK | SEAL
SPOT | GUILMON | SAKURAVALE | -2748.38 | 86.00 | -329.20 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GUILMON | SAKURAVALE | -2777.44 | 86.00 | -293.63 | 7 | 44.62 | PISO_OK | SEAL
SPOT | GUILMON | SILENTFOREST | -1466.60 | 25.25 | 3234.54 | 4 | 36.03 | PISO_OK | SEAL
SPOT | GUILMON | SILENTFOREST | -1504.16 | 19.20 | 3203.87 | 1 | 0.00 | PISO_OK | SEAL
SPOT | GUILMON | SILENTFOREST | -407.74 | 16.64 | 2744.03 | 4 | 39.45 | SEM_PISO | SEAL
SPOT | GUILMON | SILENTFOREST | -99.32 | 21.71 | 3288.84 | 4 | 32.92 | SEM_PISO | SEAL
SPOT | GUILMON | SILVERLAKE | 934.79 | 18.71 | 3217.53 | 3 | 32.22 | SEM_PISO | SEAL
SPOT | GUILMON | SILVERLAKE | 966.55 | 20.28 | 3096.07 | 3 | 33.28 | SEM_PISO | SEAL
SPOT | GULFMON | VERDANDISERVER | -14788.21 | 25.92 | 820.00 | 2 | 32.57 | PISO_OK | SEAL
SPOT | GULFMON | VERDANDISERVER | -14805.92 | 25.88 | 866.32 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | GULFMON | VERDANDISERVER | -14819.53 | 33.30 | 784.71 | 4 | 37.04 | PISO_OK | SEAL
SPOT | HACKMON | SILENTFOREST | -251.90 | 43.24 | 3323.81 | 4 | 32.07 | SEM_PISO | SEAL
SPOT | HACKMON | SILENTFOREST | 278.22 | 85.80 | 3381.56 | 1 | 0.00 | PISO_OK | SEAL
SPOT | HACKMON | SILENTFOREST | 331.55 | 65.94 | 3391.47 | 4 | 28.60 | PISO_OK | SEAL
SPOT | HACKMON | SILENTFOREST | 432.94 | 11.17 | 4522.88 | 2 | 3.39 | SEM_PISO | SEAL
SPOT | HOUOUMON | VERDANDISERVER | -15805.76 | 143.24 | -654.27 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | IKKAKUMON | EMERALDJUNGLE | 2487.04 | 39.27 | 312.72 | 7 | 36.84 | SEM_PISO | SEAL
SPOT | IMPMON | SILENTFOREST | -497.34 | 7.61 | 2602.03 | 3 | 34.65 | SEM_PISO | SEAL
SPOT | IMPMON | SILENTFOREST | -605.03 | 17.94 | 1699.53 | 4 | 37.87 | SEM_PISO | SEAL
SPOT | IMPMON | SILENTFOREST | -644.77 | 19.85 | 1727.10 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | KABUTERIMON | EMERALDJUNGLE | 3067.71 | 79.97 | -2196.12 | 7 | 35.16 | SEM_PISO | SEAL
SPOT | KABUTERIMON | EMERALDJUNGLE | 3136.76 | -42.13 | -1997.98 | 5 | 41.72 | SEM_PISO | SEAL
SPOT | KABUTERIMON | EMERALDJUNGLE | 3163.97 | -42.04 | -2037.97 | 2 | 20.77 | SEM_PISO | SEAL
SPOT | KABUTERIMON | EMERALDJUNGLE | 3185.92 | -42.24 | -1963.92 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | KABUTERIMON | EMERALDJUNGLE | 3213.39 | 43.10 | -1863.66 | 7 | 41.92 | SEM_PISO | SEAL
SPOT | KABUTERIMON | EMERALDJUNGLE | 3235.11 | 42.91 | -1912.88 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | KODOKUGUMON | SILENTFOREST | -227.56 | 24.55 | 3609.72 | 4 | 31.33 | SEM_PISO | SEAL
SPOT | KODOKUGUMON | SILENTFOREST | 101.83 | 38.09 | 4286.43 | 4 | 36.22 | SEM_PISO | SEAL
SPOT | KUDAMON | SILVERLAKE | 26.33 | 36.96 | 4219.18 | 2 | 15.92 | SEM_PISO | SEAL
SPOT | LEKISMON | SAKURAVALE | -2812.21 | 74.00 | -151.93 | 7 | 42.42 | PISO_OK | SEAL
SPOT | LEOPARDMONX | VERDANDISERVER | -15796.74 | 135.60 | -631.41 | 2 | 11.91 | SEM_PISO | SEAL
SPOT | LEOPARDMONX | VERDANDISERVER | -15816.59 | 153.85 | -626.36 | 5 | 34.94 | SEM_PISO | SEAL
SPOT | LOPMON | SILENTFOREST | -1158.85 | 18.51 | 2817.37 | 3 | 36.78 | PISO_OK | SEAL
SPOT | LOPMON | SILENTFOREST | -1179.94 | 16.89 | 2870.03 | 1 | 0.00 | PISO_OK | SEAL
SPOT | LOPMON | SILENTFOREST | -1593.80 | 13.64 | 3101.00 | 4 | 37.00 | PISO_OK | SEAL
SPOT | LOPMON | SILENTFOREST | -1635.33 | 9.14 | 3067.31 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | LOPMON | SILENTFOREST | 406.67 | 27.83 | 4280.17 | 4 | 36.09 | PISO_OK | SEAL
SPOT | LOPMON | SILENTFOREST | 64.58 | 18.12 | 2899.93 | 4 | 37.12 | SEM_PISO | SEAL
SPOT | LOPMON | SILVERLAKE | 548.17 | 53.71 | 3075.85 | 3 | 19.82 | SEM_PISO | SEAL
SPOT | LOPMON | SILVERLAKE | 638.11 | 18.73 | 4028.32 | 3 | 29.99 | PISO_OK | SEAL
SPOT | LUNAMON | MIRRORLAKE | -275.02 | 12.82 | 1441.08 | 1 | 0.00 | PISO_OK | SEAL
SPOT | LUNAMON | MIRRORLAKE | -322.26 | 12.71 | 1462.81 | 7 | 37.18 | PISO_OK | SEAL
SPOT | LUNAMON | MIRRORLAKE | -382.18 | 13.36 | 1436.53 | 2 | 38.96 | PISO_OK | SEAL
SPOT | LUNAMON | MIRRORLAKE | -474.12 | 12.04 | 1479.95 | 7 | 32.13 | SEM_PISO | SEAL
SPOT | LUNAMON | SILENTFOREST | -167.57 | 15.26 | 2842.53 | 3 | 29.00 | SEM_PISO | SEAL
SPOT | LUNAMON | SILENTFOREST | -33.11 | 39.85 | 4063.35 | 4 | 35.94 | PISO_OK | SEAL
SPOT | LUNAMON | SILENTFOREST | -520.12 | 20.34 | 3021.84 | 3 | 28.06 | SEM_PISO | SEAL
SPOT | LUNAMON | SILENTFOREST | 792.91 | 23.21 | 3059.04 | 4 | 38.25 | SEM_PISO | SEAL
SPOT | LUNAMON | SILVERLAKE | -225.89 | 27.01 | 3708.40 | 3 | 35.89 | SEM_PISO | SEAL
SPOT | MACHGAOGAMON | EMERALDJUNGLE | 2042.89 | 71.38 | 380.82 | 7 | 38.65 | SEM_PISO | SEAL
SPOT | MACHGAOGAMON | EMERALDJUNGLE | 2205.43 | 61.11 | 396.97 | 7 | 36.66 | SEM_PISO | SEAL
SPOT | MACHGAOGAMON | EMERALDJUNGLE | 2505.97 | 42.53 | 523.89 | 7 | 36.95 | SEM_PISO | SEAL
SPOT | MACHGAOGAMON | SKYREACHHIGHLANDS | 831.22 | 128.89 | -2221.21 | 7 | 37.06 | SEM_PISO | SEAL
SPOT | MACHGAOGAMON | SKYREACHHIGHLANDS | 877.81 | 26.08 | -2385.46 | 2 | 26.80 | SEM_PISO | SEAL
SPOT | MACHGAOGAMON | SKYREACHHIGHLANDS | 922.13 | 26.20 | -2414.70 | 6 | 38.61 | SEM_PISO | SEAL
SPOT | MAGNAMONX | VERDANDISERVER | -15796.02 | 124.76 | -644.80 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MAGNAMONX | VERDANDISERVER | -15820.36 | 150.75 | -615.69 | 5 | 21.10 | SEM_PISO | SEAL
SPOT | MEGADRAMON | VERDANDIDEPTHS | -17000.06 | -102.84 | -1042.36 | 1 | 0.00 | PISO_OK | SEAL
SPOT | MEGADRAMON | VERDANDIDEPTHS | -17042.59 | -101.19 | -1073.41 | 5 | 37.88 | PISO_OK | SEAL
SPOT | MEGADRAMON | VERDANDIDEPTHS | -17089.49 | -102.93 | -1040.87 | 1 | 0.00 | PISO_OK | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -15095.94 | 42.87 | -766.09 | 2 | 17.79 | SEM_PISO | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -15144.72 | 29.09 | -768.73 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -15823.58 | 151.92 | -629.63 | 5 | 23.82 | SEM_PISO | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -16205.87 | 128.25 | -598.07 | 4 | 29.02 | PISO_OK | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -16368.63 | 22.63 | 178.24 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -16428.07 | 22.78 | 204.32 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGADRAMON | VERDANDISERVER | -16456.40 | 18.63 | 119.73 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGAKABUTERIMON | EMERALDJUNGLE | 2885.32 | 48.35 | -1904.29 | 6 | 38.86 | SEM_PISO | SEAL
SPOT | MEGAKABUTERIMON | EMERALDJUNGLE | 2920.90 | 53.48 | -1876.72 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGAKABUTERIMON | VERDANDISERVER | -16372.17 | 16.68 | 157.40 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGAKABUTERIMON | VERDANDISERVER | -16427.12 | 6.00 | 169.41 | 1 | 0.00 | PISO_OK | SEAL
SPOT | MEGAKABUTERIMON | VERDANDISERVER | -16684.98 | 26.99 | 66.47 | 4 | 41.49 | SEM_PISO | SEAL
SPOT | MEGAKABUTERIMON | VERDANDISERVER | -16735.12 | 28.68 | 112.22 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGIDRAMONX | VERDANDISERVER | -15070.95 | 52.95 | -785.18 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGIDRAMONX | VERDANDISERVER | -15078.26 | 35.58 | -717.79 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGIDRAMONX | VERDANDISERVER | -15121.94 | 40.88 | -800.99 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | MEGIDRAMONX | VERDANDISERVER | -15142.54 | 19.61 | -774.67 | 1 | 0.00 | PISO_OK | SEAL
SPOT | OPHANIMON | VERDANDISERVER | -15814.95 | 151.54 | -628.22 | 5 | 24.45 | SEM_PISO | SEAL
SPOT | PORCUPAMON | VERDANDISERVER | -16375.93 | 13.73 | 182.75 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | PORCUPAMON | VERDANDISERVER | -16387.53 | 6.00 | 134.70 | 1 | 0.00 | PISO_OK | SEAL
SPOT | PORCUPAMON | VERDANDISERVER | -16446.19 | 10.14 | 118.92 | 2 | 18.92 | SEM_PISO | SEAL
SPOT | PORCUPAMON | VERDANDISERVER | -16532.23 | 30.89 | -116.33 | 4 | 38.20 | SEM_PISO | SEAL
SPOT | RAPIDMON | FROSTVEIL | -2322.43 | -42.89 | -3013.48 | 1 | 0.00 | PISO_OK | SEAL
SPOT | RAPIDMON | FROSTVEIL | -2345.72 | -43.16 | -2973.27 | 5 | 39.88 | PISO_OK | SEAL
SPOT | RAPIDMON | FROSTVEIL | -2369.55 | -43.09 | -2893.13 | 1 | 0.00 | PISO_OK | SEAL
SPOT | RAPIDMON | FROSTVEIL | -2397.86 | -42.89 | -2994.58 | 2 | 24.50 | PISO_OK | SEAL
SPOT | RAPIDMON | FROSTVEIL | -2523.56 | 94.02 | -3220.59 | 5 | 27.14 | SEM_PISO | SEAL
SPOT | RAPIDMON | SKYREACHHIGHLANDS | 118.62 | 95.81 | -1577.29 | 7 | 36.36 | PISO_OK | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2092.41 | 21.30 | 1446.15 | 7 | 37.82 | SEM_PISO | SEAL
SPOT | SERAPHIMON | VERDANDISERVER | -15820.80 | 150.53 | -617.05 | 5 | 32.15 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | EMBERPEAKS | 979.53 | 39.17 | -4114.08 | 7 | 36.16 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | FROSTVEIL | -2672.01 | 84.27 | -3357.94 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | FROSTVEIL | -2725.90 | 85.88 | -3380.79 | 6 | 37.23 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -15082.47 | 45.98 | -791.21 | 3 | 19.89 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -15127.81 | 19.16 | -728.53 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -16371.21 | 16.46 | 155.28 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -16412.44 | 6.00 | 109.32 | 1 | 0.00 | PISO_OK | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -16422.25 | 20.46 | 210.72 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -16467.21 | 6.00 | 168.08 | 1 | 0.00 | PISO_OK | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -17107.34 | 45.22 | -770.24 | 5 | 42.31 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -17113.42 | 41.07 | -822.20 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | SHADOWWEREGARURUMON | VERDANDISERVER | -17130.31 | 39.30 | -727.48 | 1 | 0.00 | PISO_OK | SEAL
SPOT | SILPHYMON | VERDANDISERVER | -16392.71 | 17.26 | 171.56 | 2 | 25.98 | SEM_PISO | SEAL
SPOT | SILPHYMON | VERDANDISERVER | -16453.83 | 15.13 | 122.33 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | STINGMON | VERDANDISERVER | -16370.95 | 14.81 | 161.35 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | STINGMON | VERDANDISERVER | -16447.74 | 12.81 | 191.40 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | TENTOMON | SILENTFOREST | 444.88 | 79.40 | 3490.24 | 1 | 0.00 | PISO_OK | SEAL
SPOT | TENTOMON | SILENTFOREST | 469.66 | 73.50 | 3549.98 | 4 | 41.32 | PISO_OK | SEAL
SPOT | TERRIERMON | SILENTFOREST | -1125.57 | 18.19 | 3304.24 | 4 | 34.45 | PISO_OK | SEAL
SPOT | TERRIERMON | SILENTFOREST | -1144.91 | 18.78 | 3348.16 | 1 | 0.00 | SEM_PISO | SEAL
SPOT | TERRIERMON | SILENTFOREST | -361.21 | 55.31 | 3891.75 | 4 | 39.36 | SEM_PISO | SEAL
SPOT | TERRIERMON | SILENTFOREST | -432.20 | 4.59 | 1329.72 | 4 | 30.63 | PISO_OK | SEAL
SPOT | TERRIERMON | SILVERLAKE | 142.60 | 87.12 | 3353.50 | 3 | 9.49 | SEM_PISO | SEAL
SPOT | TURUIEMON | SUNSCORCHDESERT | 1498.55 | 19.44 | 1190.36 | 7 | 38.88 | SEM_PISO | SEAL
SPOT | TURUIEMON | SUNSCORCHDESERT | 2220.66 | 54.84 | 508.28 | 7 | 38.44 | SEM_PISO | SEAL
SPOT | VEEMON | SILENTFOREST | 483.41 | 30.56 | 3878.14 | 4 | 29.49 | PISO_OK | SEAL
SPOT | VEEMON | SILVERLAKE | -306.82 | 67.39 | 4034.06 | 3 | 32.79 | SEM_PISO | SEAL
SPOT | VEEMON | SILVERLAKE | 545.54 | 20.90 | 3452.38 | 3 | 28.00 | PISO_OK | SEAL
SPOT | WEREGARURUMON | SKYREACHHIGHLANDS | -268.93 | 99.73 | -1882.93 | 7 | 38.09 | PISO_OK | SEAL
SPOT | WEREGARURUMON | SKYREACHHIGHLANDS | -276.21 | 106.26 | -1678.25 | 7 | 38.52 | PISO_OK | SEAL
SPOT | WORMMON | SILENTFOREST | -1071.73 | 23.29 | 3033.05 | 4 | 23.60 | PISO_OK | SEAL
SPOT | WORMMON | SILENTFOREST | 102.65 | 35.01 | 3051.43 | 2 | 25.59 | SEM_PISO | SEAL
SPOT | WORMMON | SILENTFOREST | 137.58 | 62.11 | 3069.07 | 2 | 28.05 | SEM_PISO | SEAL
SPOT | WORMMON | SILENTFOREST | 615.82 | 18.00 | 4171.99 | 4 | 38.00 | PISO_OK | SEAL
SPOT | WORMMON | SILVERLAKE | 285.08 | 25.75 | 3337.07 | 3 | 32.80 | SEM_PISO | SEAL
SPOT | ZUDOMON | EMERALDJUNGLE | 2202.55 | 89.55 | 83.75 | 7 | 36.49 | SEM_PISO | SEAL
SPOT | ZUDOMON | EMERALDJUNGLE | 2208.53 | 76.64 | -175.37 | 7 | 38.15 | SEM_PISO | SEAL
SPOT | ZUDOMON | SKYREACHHIGHLANDS | 249.18 | 99.08 | -2944.90 | 7 | 38.47 | SEM_PISO | SEAL
]=]
local LEGACY_HINTS=[=[
SPOT | GOMAMON | SILENTFOREST | -1009.70 | 52.41 | 2057.48 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | -1034.57 | 45.95 | 2106.00 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | -1049.85 | 48.93 | 2081.74 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | -1050.92 | 53.85 | 2048.41 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | 1130.99 | 22.94 | 3219.12 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | 1154.40 | 24.07 | 3277.82 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | 1164.58 | 21.63 | 3200.97 | 1 | SEAL
SPOT | GOMAMON | SILENTFOREST | 1182.06 | 22.66 | 3245.80 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | -575.29 | 29.81 | 4264.87 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | -591.01 | 25.86 | 4330.22 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | -619.40 | 15.56 | 4300.80 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | 116.01 | 3.43 | 4518.49 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | 151.52 | 5.24 | 4515.73 | 2 | SEAL
SPOT | GOMAMON | SILVERLAKE | 830.09 | 21.30 | 4202.23 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | 855.71 | 21.35 | 4155.63 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | 873.75 | 23.33 | 4196.20 | 1 | SEAL
SPOT | GOMAMON | SILVERLAKE | 904.02 | 12.94 | 4004.03 | 1 | SEAL
SPOT | OURYUMON | VERDANDISERVER | -15808.86 | 140.41 | -658.17 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2579.68 | 26.56 | 1695.94 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2581.37 | 26.65 | 1668.82 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2610.76 | 25.99 | 1717.76 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2618.99 | 25.82 | 1692.31 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2632.68 | 25.48 | 1669.50 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2632.97 | 25.59 | 1715.55 | 1 | SEAL
SPOT | REPPAMON | SUNSCORCHDESERT | 2649.64 | 25.18 | 1697.31 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2053.84 | 21.24 | 1443.89 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2061.94 | 21.87 | 1467.92 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2082.41 | 21.63 | 1454.75 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2087.08 | 22.26 | 1480.94 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2088.25 | 20.43 | 1405.25 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2113.72 | 22.21 | 1475.16 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2127.09 | 21.27 | 1435.80 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2273.13 | 21.35 | 1432.38 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2276.27 | 20.04 | 1397.98 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2298.67 | 23.11 | 1462.61 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2301.49 | 21.20 | 1427.34 | 1 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2319.08 | 19.93 | 1394.78 | 2 | SEAL
SPOT | SEADRAMON | SUNSCORCHDESERT | 2335.39 | 21.87 | 1438.97 | 1 | SEAL
SPOT | SLEIPMONX | VERDANDISERVER | -15800.16 | 136.78 | -611.73 | 1 | SEAL
SPOT | SLEIPMONX | VERDANDISERVER | -15805.40 | 142.17 | -633.80 | 3 | SEAL
SPOT | SLEIPMONX | VERDANDISERVER | -15830.10 | 153.20 | -636.32 | 2 | SEAL
SPOT | SLEIPMONX | VERDANDISERVER | -15835.06 | 161.94 | -605.86 | 2 | SEAL
]=]
local P=game:GetService("Players").LocalPlayer
local PG=P:WaitForChild("PlayerGui")
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
local expected={}
for _,k in ipairs(EXPECTED) do expected[k]=true end
local aliases={SPROUTMEADOWS="SILVERLAKE",WHISPERWOOD="SILENTFOREST",VERDANDI="VERDANDISERVER"}
local towns={
 {"VILLAGE OF BEGINNING","SILVERLAKE"},{"MOONHOWL HAMLET","SILENTFOREST"},
 {"LUNARIA LANDING","MIRRORLAKE"},{"PETALFALL VILLAGE","SAKURAVALE"},
 {"SANDSONG VILLAGE","SUNSCORCHDESERT"},{"HIVEWOOD VILLAGE","EMERALDJUNGLE"},
 {"CLOUDCREST VILLAGE","SKYREACHHIGHLANDS"},{"HEARTHFROST VILLAGE","FROSTVEIL"},
 {"CINDERFORGE VILLAGE","EMBERPEAKS"}
}
local regions={VERDANDISERVER=true,VERDANDIDEPTHS=true}
for _,v in ipairs(towns) do regions[v[2]]=true end
local function norm(s) return tostring(s or ""):gsub("<[^>]+>",""):upper():gsub("[^%w]","") end
local function regionKey(s) local k=norm(s);return aliases[k] or k end
local function flatDist(a,b) return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2) end
local function world(p)
 if not p then return nil end
 if p.X>10000 and p.Z< -10000 and p.Y>900 then return "DG" end
 if p.X< -10500 and p.X> -22000 then return "VERDANDI" end
 if math.abs(p.X)<10000 and math.abs(p.Z)<10000 and p.Y<900 then return "BASE" end
end
local function regionOf(folder,p)
 local w=world(p);if w~="BASE" and w~="VERDANDI" then return nil end
 local v=folder.Parent;local found
 while v and v~=workspace do
  local k=regionKey(v.Name)
  if k:find("BOSS",1,true) or k:find("DUNGEON",1,true) or k:find("RAID",1,true) then return nil end
  if k=="VERDANDIDEPTHS" and w=="VERDANDI" then return k end
  if regions[k] and ((w=="BASE" and not k:find("VERDANDI",1,true)) or (w=="VERDANDI" and k=="VERDANDISERVER")) then found=found or k end
  v=v.Parent
 end
 return found or (w=="VERDANDI" and "VERDANDIUNKNOWN" or "BASEUNKNOWN")
end
local function mobName(m)
 local raw=norm(m:GetAttribute("Form") or m.Name)
 local nm=norm(m.Name)
 for _,s in ipairs({raw,nm}) do
  if expected[s] then return s end
  local wild=s:match("^WILD(.+)$")
  if wild and expected[wild] then return wild end
 end
 -- Extra species are kept separately, without claiming a farmable seal.
 return raw:gsub("^WILD","")
end
local old=PG:FindFirstChild("SovereignsSpotMapper")
if old then old:Destroy() end
local gui=Instance.new("ScreenGui",PG)
gui.Name="SovereignsSpotMapper";gui.ResetOnSpawn=false;gui.DisplayOrder=220
local frame=Instance.new("Frame",gui)
frame.AnchorPoint=Vector2.new(1,1);frame.Position=UDim2.new(1,-12,1,-12)
frame.Size=UDim2.fromOffset(286,123);frame.BackgroundColor3=Color3.fromRGB(19,20,35);frame.BorderSizePixel=0
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,10)
local label=Instance.new("TextLabel",frame)
label.Position=UDim2.fromOffset(9,5);label.Size=UDim2.fromOffset(268,65)
label.BackgroundTransparency=1;label.Font=Enum.Font.GothamMedium;label.TextSize=13
label.TextColor3=Color3.fromRGB(236,240,251);label.TextWrapped=true
label.Text="SPOT MAPPER • Pause o Sovereigns e desligue Auto Skills.\nINICIAR para mapear."
local function button(title,x,w,color)
 local b=Instance.new("TextButton",frame)
 b.Position=UDim2.fromOffset(x,79);b.Size=UDim2.fromOffset(w,35)
 b.BackgroundColor3=color;b.TextColor3=Color3.fromRGB(245,248,253)
 b.Font=Enum.Font.GothamBold;b.TextSize=12;b.Text=title;b.BorderSizePixel=0
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 return b
end
local start=button("INICIAR SCAN",9,128,Color3.fromRGB(23,128,87))
local copy=button("COPIAR LOG",145,132,Color3.fromRGB(58,67,111))
local running,busy=false,false
local spots,visits,events={},{},{}
local targets={}
local legacyHints={}
local RESUME_FILE="Sovereigns_SpotMapper_Resume.txt"
local coverageVisited={}
local initialFound=0
local snapshots=0
local save
local streamPending=false
local streamDisabled=false
local function note(s) events[#events+1]=tostring(s);print("[SPOT MAPPER] "..tostring(s)) end
local function root()
 local c=P.Character;return c and c:FindFirstChild("HumanoidRootPart")
end
local function pos() local r=root();return r and r.Position end
local function check() if not running or not gui.Parent then error("SCAN_CANCELADO",0) end end
local function waitFor(fn,t)
 local deadline=os.clock()+t
 repeat check();local v=fn();if v then return v end;task.wait(.12) until os.clock()>=deadline
end
local function totals()
 local seen,n,dense= {},0,0
 for k,byRegion in pairs(spots) do
  for region,list in pairs(byRegion) do
   if expected[k] and regions[region] and #list>0 then seen[k]=true end
   for _,s in ipairs(list) do n=n+1;if s.n>=4 then dense=dense+1 end end
  end
 end
 local found=0;for _ in pairs(seen) do found=found+1 end
 return found,n,dense,seen
end
local function display(msg)
 local f,n,d=totals()
 label.Text=string.format("%s\n%d/%d seals | +%d nesta rodada | %d spots",msg,f,#EXPECTED,math.max(0,f-initialFound),n)
end
-- The F radius is a mapping estimate, not a claim about the game's hitbox.
-- Every score uses actual simultaneous model positions. Output includes radius
-- needed to hit all members, so the main bot can validate the safe range.
local GROUP_RADIUS=45
local function chooseGroup(points)
 local best
 local function consider(x,y,z)
  local members,n,far,sum,ys={},0,0,0,0
  for i,p in ipairs(points) do
   local d2=(p.X-x)^2+(p.Z-z)^2
   if d2<=GROUP_RADIUS^2 and math.abs(p.Y-y)<=14 then
    n=n+1;members[i]=true;far=math.max(far,d2);sum=sum+d2;ys=ys+p.Y
   end
  end
  if n>0 and (not best or n>best.n or (n==best.n and (far<best.far-0.01 or (math.abs(far-best.far)<=.01 and sum<best.sum)))) then
   best={p=Vector3.new(x,ys/n,z),n=n,far=far,sum=sum,members=members}
  end
 end
 -- A minimum enclosing circle is determined by one, two, or three points.
 -- Restrict pair/triple candidates to local neighbours to keep mobile cost bounded.
 for _,a in ipairs(points) do
  consider(a.X,a.Y,a.Z)
  local near={}
  for _,b in ipairs(points) do
   if b~=a and flatDist(a,b)<=GROUP_RADIUS*2 and math.abs(a.Y-b.Y)<=14 then near[#near+1]=b end
  end
  table.sort(near,function(b,c)return flatDist(a,b)<flatDist(a,c)end)
  for i=1,math.min(12,#near) do
   local b=near[i]
   consider((a.X+b.X)/2,(a.Y+b.Y)/2,(a.Z+b.Z)/2)
   for j=i+1,math.min(12,#near) do
    local c=near[j]
    local bx,bz=b.X-a.X,b.Z-a.Z
    local cx,cz=c.X-a.X,c.Z-a.Z
    local det=2*(bx*cz-bz*cx)
    if math.abs(det)>.01 then
     local b2,c2=bx*bx+bz*bz,cx*cx+cz*cz
     local x=a.X+(cz*b2-bz*c2)/det
     local z=a.Z+(bx*c2-cx*b2)/det
     if (x-a.X)^2+(z-a.Z)^2<=GROUP_RADIUS^2 then consider(x,(a.Y+b.Y+c.Y)/3,z) end
    end
   end
  end
 end
 return best
end
local function splitGroups(points)
 local out={}
 while #points>0 do
  local b=chooseGroup(points)
  if not b then break end
  out[#out+1]={p=b.p,n=b.n,radius=math.sqrt(b.far)}
  local left={}
  for i,p in ipairs(points) do if not b.members[i] then left[#left+1]=p end end
  points=left
 end
 return out
end
local function floorCenter(p,excluded)
 local ok,hit=pcall(function()
  local params=RaycastParams.new()
  params.FilterType=Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances=excluded
  params.RespectCanCollide=true
  return workspace:Raycast(p+Vector3.new(0,3,0),Vector3.new(0,-25,0),params)
 end)
 if ok and hit and hit.Normal.Y>=.55 and math.abs(hit.Position.Y-p.Y)<=14 then
  return Vector3.new(p.X,hit.Position.Y,p.Z),true
 end
 return p,false
end
local function record(k,r,p,n,radius,floor)
 local byRegion=spots[k] or {};spots[k]=byRegion
 local list=byRegion[r] or {};byRegion[r]=list
 local best={p=p,n=n,radius=radius,floor=floor}
 local function better(a,b)
  return a.n>b.n or (a.n==b.n and ((a.floor and not b.floor) or (a.floor==b.floor and a.radius<b.radius)))
 end
 -- Merge repeated observations of the same neighbourhood without ever
 -- summing mob counts from different frames or respawn waves.
 for i=#list,1,-1 do
  local old=list[i]
  if flatDist(p,old.p)<=45 and math.abs(p.Y-old.p.Y)<=18 then
   if better(old,best) then best=old end
   table.remove(list,i)
  end
 end
 list[#list+1]=best
end
local function readCenters(data)
 if type(data)~="string" then return end
 for line in data:gmatch("[^\r\n]+") do
  local k,r,x,y,z,n,rad,piso=line:match("^SPOT | ([%w]+) | ([%w]+) | ([%-%d%.]+) | ([%-%d%.]+) | ([%-%d%.]+) | (%d+) | ([%d%.]+) | ([%w_]+) | SEAL$")
  x,y,z,n,rad=tonumber(x),tonumber(y),tonumber(z),tonumber(n),tonumber(rad)
  if expected[k] and regions[r] and x and y and z and n and rad and n>=1 and n<=100 and rad>=0 and rad<=45.01
   and math.abs(x)<22000 and math.abs(y)<900 and math.abs(z)<10000 then
   local p=Vector3.new(x,y,z)
   if world(p)==(r:find("VERDANDI",1,true) and "VERDANDI" or "BASE") then record(k,r,p,n,rad,piso=="PISO_OK") end
  end
 end
end
local function seed()
 readCenters(SEED_CENTERS)
 if type(readfile)=="function" then
  local ok,data=pcall(readfile,RESUME_FILE)
  if ok then readCenters(data) end
 end
 for line in LEGACY_HINTS:gmatch("[^\r\n]+") do
  local k,r,x,y,z=line:match("^SPOT | ([%w]+) | ([%w]+) | ([%-%d%.]+) | ([%-%d%.]+) | ([%-%d%.]+)")
  x,y,z=tonumber(x),tonumber(y),tonumber(z)
  if expected[k] and regions[r] and x and y and z then legacyHints[#legacyHints+1]={key=k,region=r,p=Vector3.new(x,y,z)} end
 end
end
local function prepareTargets()
 local f,_,_,seen=totals()
 initialFound=f;targets={};coverageVisited={}
 for _,k in ipairs(EXPECTED) do if not seen[k] then targets[k]=true end end
end
local function regionNeeded(r)
 for k in pairs(targets) do
  if EXPECTED_REGIONS[k] and EXPECTED_REGIONS[k][r] then
   local dense=false
   for _,list in pairs(spots[k] or {}) do
    for _,sp in ipairs(list) do if sp.n>=4 then dense=true;break end end
    if dense then break end
   end
   if not dense then return true end
  end
 end
 return false
end
local function worldNeeded(w)
 for r in pairs(regions) do
  local rw=r:find("VERDANDI",1,true) and "VERDANDI" or "BASE"
  if rw==w and regionNeeded(r) then return true end
 end
 return false
end
local function scanMobs()
 local rows={}
 for _,folder in ipairs(workspace:GetDescendants()) do
  if folder.Name=="WildDigimon" and (folder:IsA("Folder") or folder:IsA("Model")) then
   for _,m in ipairs(folder:GetChildren()) do
    if m:IsA("Model") and tonumber(m:GetAttribute("MobLevel")) and not m:GetAttribute("Dead") then
     local h=m:FindFirstChildOfClass("Humanoid")
     if h and h.Health>0 and m.Parent then
      local ok,p=pcall(function() return m:GetPivot().Position end)
      if ok and p then rows[#rows+1]={p=p,world=world(p)} end
     end
    end
   end
  end
 end
 return rows
end
local function snapshot()
 check()
 local groups={}
 local excluded=P.Character and {P.Character} or {}
 for _,folder in ipairs(workspace:GetDescendants()) do
  if folder.Name=="WildDigimon" and (folder:IsA("Folder") or folder:IsA("Model")) then
   excluded[#excluded+1]=folder
   for _,m in ipairs(folder:GetChildren()) do
    if m:IsA("Model") and tonumber(m:GetAttribute("MobLevel")) and not m:GetAttribute("Dead")
     and not m:GetAttribute("Boss") and not m:GetAttribute("IsBoss") and not m:GetAttribute("WorldBoss") then
     local h=m:FindFirstChildOfClass("Humanoid")
     if h and h.Health>0 and m.Parent then
      local ok,p=pcall(function() return m:GetPivot().Position end)
      if ok and p then
       local r=regionOf(folder,p);local k=mobName(m)
       if r and targets[k] and regions[r] then
        local id=k.."@"..r
        local g=groups[id] or {key=k,region=r,points={}};groups[id]=g;g.points[#g.points+1]=p
       end
      end
     end
    end
   end
  end
 end
 for _,g in pairs(groups) do
  for _,sp in ipairs(splitGroups(g.points)) do
   local center,confirmed=floorCenter(sp.p,excluded)
   record(g.key,g.region,center,sp.n,sp.radius,confirmed)
  end
 end
 snapshots=snapshots+1
 if save and snapshots%15==0 then save() end
end
local function burst(name,n)
 for _=1,n or 3 do
  snapshot();display(name);task.wait(.65);check()
 end
end
local function vis(v)
 while v and v~=PG do
  if v:IsA("GuiObject") and not v.Visible then return false end
  if v:IsA("LayerCollector") and not v.Enabled then return false end
  v=v.Parent
 end
 return v==PG
end
local function buttonOf(v)
 while v and v~=PG do if v:IsA("GuiButton") and vis(v) then return v end;v=v.Parent end
end
local function findButton(scope,name)
 if not scope then return nil end
 local k=norm(name)
 for _,v in ipairs(scope:GetDescendants()) do
  if vis(v) then
   if v:IsA("GuiButton") and norm(v.Name)==k then return v end
   if (v:IsA("TextLabel") or v:IsA("TextButton")) and norm(v.Text)==k then
    local b=buttonOf(v);if b then return b end
   end
  end
 end
end
local function click(b,method)
 if not b or not vis(b) then return false end
 if type(firesignal)=="function" and method~=3 then
  local ok=pcall(function()
   if method==2 then firesignal(b.MouseButton1Click) else firesignal(b.Activated,nil,1) end
  end)
  if ok then return true end
 end
 if VIM then return pcall(function()
  local p=b.AbsolutePosition+b.AbsoluteSize/2
  local sg=b:FindFirstAncestorOfClass("ScreenGui")
  if sg and not sg.IgnoreGuiInset then p=p+game:GetService("GuiService"):GetGuiInset() end
  VIM:SendMouseButtonEvent(p.X,p.Y,0,true,game,0);task.wait(.08)
  VIM:SendMouseButtonEvent(p.X,p.Y,0,false,game,0)
 end) end
 return false
end
local function char()
 local c=P.Character
 return c,c and c:FindFirstChildOfClass("Humanoid"),c and c:FindFirstChild("HumanoidRootPart")
end
local function flat(v) return Vector3.new(v.X,0,v.Z) end
local function clean(s)
 return ((tostring(s or "")):gsub("<[^>]+>",""):gsub("%s+"," "):match("^%s*(.-)%s*$")):upper()
end
local function autoButtons()
 local hud=PG:FindFirstChild("AbilityHud")
 local list,seen={},{}
 if not hud then return list end
 local function add(b)
  if b and b:IsA("GuiButton") and vis(b) and not seen[b] then
   seen[b]=true;list[#list+1]=b
  end
 end
 local keys=hud:FindFirstChild("Keys")
 local touch=hud:FindFirstChild("Touch")
 if keys and vis(keys) then
  for _,v in ipairs(keys:GetDescendants()) do
   if v:IsA("GuiButton") and (v.Name:lower()=="auto" or (v:IsA("TextButton") and clean(v.Text)=="AUTO")) then add(v) end
   if v:IsA("TextLabel") and clean(v.Text)=="AUTO" then add(buttonOf(v)) end
  end
 end
 if touch and vis(touch) then
  for _,name in ipairs({"ATTACK","SPECIAL","ULT","ULTIMATE"}) do
   local skill=touch:FindFirstChild(name)
   if skill then
    for _,v in ipairs(skill:GetDescendants()) do
     if v:IsA("GuiButton") and (v.Name:lower()=="auto" or (v:IsA("TextButton") and (clean(v.Text)=="A" or clean(v.Text)=="AUTO"))) then add(v) end
     if v:IsA("TextLabel") and (clean(v.Text)=="A" or clean(v.Text)=="AUTO") then
      local parent=buttonOf(v);if parent~=skill then add(parent) end
     end
    end
   end
  end
 end
 if #list==0 then
  for _,v in ipairs(hud:GetDescendants()) do
   if v:IsA("GuiButton") and v.Name:lower()=="auto" then add(v) end
  end
 end
 table.sort(list,function(a,b) return a.AbsolutePosition.X<b.AbsolutePosition.X end)
 return list
end
local function autoState(b)
 if not b or not b.Parent or not vis(b) then return nil end
 local c=b.BackgroundColor3
 if c.G>.75 and c.G>c.R+.15 then return true end
 if c.R<.18 and c.G<.23 and c.B<.30 then return false end
 return nil
end

-- Auto Seal OFF branch, with mapper cancellation and UI click adapter.
local function autosOff()
 check()
 local list=autoButtons()
 if #list==0 then return false end
 for _,b in ipairs(list) do
  check()
  if autoState(b)==nil then note("AUTO estado desconhecido: "..b:GetFullName());return false end
  if autoState(b)~=false then
   for method=1,3 do
    check()
    if autoState(b)==false or autoState(b)==nil then break end
    if click(b,method) and waitFor(function() return autoState(b)==false end,1.6) then break end
   end
   if autoState(b)~=false then note("AUTO falhou: "..b:GetFullName());return false end
  end
 end
 return true
end
local lastHeal=-100
-- Same equipped recovery slot and 55% threshold as Auto Seal.
local function heal()
 local _,h=char()
 if not h or h.Health<=0 or h.MaxHealth<=0 or h.Health/h.MaxHealth*100>55 or os.clock()-lastHeal<1.5 then return end
 lastHeal=os.clock()
 local hud=PG:FindFirstChild("AbilityHud")
 local touch=hud and hud:FindFirstChild("Touch")
 local item=touch and touch:FindFirstChild("ITEM")
 if item and vis(item) then click(item,1)
 elseif VIM then pcall(function() VIM:SendKeyEvent(true,Enum.KeyCode.One,false,game);VIM:SendKeyEvent(false,Enum.KeyCode.One,false,game) end) end
end
local combat={hp=nil,hum=nil,character=nil,damage=-100,dealt=-100,attack=-100,notice=-100,hud=-100,attrLast=-100,released=-100,active=false,quiet=os.clock(),reason="sem sinal"}
local combatLinks,combatTexts,combatCandidates={},{},{}
local hpLink,actionLink
local attrs={"InCombat","IsInCombat","CombatLocked","CombatLock","InBattle"}
local COMBAT_MEMORY=5
local CLEAR_TIME=.35
local function combatText(t)
 t=clean(t):gsub("’","'")
 local fight=t:find("COMBAT",1,true) or t:find("FIGHT",1,true) or t:find("BATTLE",1,true)
 local action=t:find("TRAVEL",1,true) or t:find("SWITCH",1,true) or t:find("CHANGE",1,true) or t:find("SELECT",1,true)
 local refused=t:find("CAN'T",1,true) or t:find("CANNOT",1,true) or t:find("BLOCKED",1,true)
 if t:find("MIDDLE OF A FIGHT",1,true) or (action and refused and fight) then return "notice",t end
 if t=="IN COMBAT" or t=="COMBAT LOCKED" or t=="IN BATTLE" or t:match("^IN COMBAT%s+%d+") or t:match("^IN BATTLE%s+%d+") then return "hud",t end
end
local function watchCombatText(v)
 if combatTexts[v] or v:IsDescendantOf(gui) or not (v:IsA("TextLabel") or v:IsA("TextButton")) then return end
 local function update()
  local kind,t=combatText(v.Text)
  if kind then
   local old=combatCandidates[v]
   combatCandidates[v]={kind=kind,text=t,seen=old and old.text==t and old.seen or nil}
  else combatCandidates[v]=nil end
 end
 combatTexts[v]=v:GetPropertyChangedSignal("Text"):Connect(update);update()
end
local function unwatchCombatText(v)
 local c=combatTexts[v];if c then c:Disconnect();combatTexts[v]=nil end
 combatCandidates[v]=nil
end
-- Action aparece antes do dano; os medidores mudam quando o dano ocorre.
-- Nao sao flags do servidor: mantem-se a janela conservadora de combate.
local function attackAction(v)
 return type(v)=="string" and v:lower():match("^attack%d+$")~=nil
end
local function combatSignals(c,now)
 local attacking=attackAction(P:GetAttribute("Action")) or (c and attackAction(c:GetAttribute("Action")))
 if attacking then combat.attack=now end
 local dealt=tonumber(P:GetAttribute("MeterDealt"))
 local taken=tonumber(P:GetAttribute("MeterTaken"))
 if dealt and combat.dealtTotal and dealt>combat.dealtTotal then combat.dealt=now end
 if taken and combat.takenTotal and taken>combat.takenTotal then combat.damage=now end
 if dealt then combat.dealtTotal=dealt end
 if taken then combat.takenTotal=taken end
 return attacking
end
local function combatEvidence(now,attribute,hud,attacking)
 if attribute then return true,attribute end
 if hud then return true,hud end
 if attacking then return true,"Action: ataque ativo" end
 if combat.damage>combat.released and now-combat.damage<COMBAT_MEMORY then return true,"dano recebido" end
 if combat.notice>combat.released and now-combat.notice<COMBAT_MEMORY then return true,"aviso de combate" end
 if combat.dealt>combat.released and now-combat.dealt<COMBAT_MEMORY then return true,"dano causado (MeterDealt)" end
 if combat.attack>combat.released and now-combat.attack<COMBAT_MEMORY then return true,"ataque recente (Action)" end
 if combat.hud>combat.released and now-combat.hud<COMBAT_MEMORY then return true,"HUD de batalha recente" end
 if combat.attrLast>combat.released and now-combat.attrLast<COMBAT_MEMORY then return true,"atributo de combate recente" end
 return false,"sem sinal de combate"
end
local function bindCombatHealth(c,h)
 if combat.character~=c then
  combat.character=c;combat.attrActive=false
  if actionLink then actionLink:Disconnect();actionLink=nil end
  if c then actionLink=c:GetAttributeChangedSignal("Action"):Connect(function()
   if running and gui.Parent then combatSignals(c,os.clock()) end
  end) end
 end
 if combat.hum==h then return end
 if hpLink then hpLink:Disconnect();hpLink=nil end
 combat.hum=h;combat.hp=h and h.Health or nil
 if h then hpLink=h.HealthChanged:Connect(function(hp)
  if not running or not gui.Parent then return end
  if combat.hp and hp<combat.hp-1 then combat.damage=os.clock() end
  combat.hp=hp
 end) end
end
local function combatFlag()
 local now=os.clock();local c,h=char()
 bindCombatHealth(c,h)
 local attacking=combatSignals(c,now)
 if h and combat.hp and h.Health<combat.hp-1 then combat.damage=now end
 if h then combat.hp=h.Health end
 local attribute,hasFalse
 for _,a in ipairs(attrs) do
  local pv=P:GetAttribute(a);local cv=c and c:GetAttribute(a)
  if pv==true or cv==true then attribute=attribute or ("atributo "..a) end
  if pv==false or cv==false then hasFalse=true end
 end
 if attribute then
  combat.attrActive=true;combat.attrLast=now
 elseif combat.attrActive then
  combat.attrActive=false
  if hasFalse then combat.released=now end
 end
 local hud
 for v,item in pairs(combatCandidates) do
  if vis(v) then
   if item.kind=="hud" then hud=hud or item.text;combat.hud=now
   elseif not item.seen then combat.notice=now;item.seen=true end
  else item.seen=nil end
 end
 local active,reason=combatEvidence(now,attribute,hud,attacking)
 if active~=combat.active then
  combat.active=active
  if not active then combat.quiet=now end
  if running then note("COMBATE "..(active and "ATIVO" or "SEM SINAL").." | "..reason) end
 end
 combat.reason=reason
 return active,reason
end
local function combatClear()
 return not combatFlag() and os.clock()-combat.quiet>=CLEAR_TIME
end
local function stopCombatMonitor()
 for _,c in ipairs(combatLinks) do c:Disconnect() end
 for _,c in pairs(combatTexts) do c:Disconnect() end
 if hpLink then hpLink:Disconnect();hpLink=nil end
 if actionLink then actionLink:Disconnect();actionLink=nil end
 combatLinks={};combatTexts={};combatCandidates={}
 combat.hum=nil;combat.character=nil;combat.hp=nil
end

local function startCombatMonitor()
 combat={hp=nil,hum=nil,character=nil,damage=-100,dealt=-100,attack=-100,notice=-100,hud=-100,attrLast=-100,released=-100,active=false,quiet=os.clock(),reason="sem sinal"}
for _,v in ipairs(PG:GetDescendants()) do watchCombatText(v) end
combatLinks[1]=PG.DescendantAdded:Connect(watchCombatText)
combatLinks[2]=PG.DescendantRemoving:Connect(unwatchCombatText)
local elapsed=0
-- Eventos dos atributos confirmados: registra a evidencia mesmo entre ticks.
for _,key in ipairs({"Action","MeterDealt","MeterTaken"}) do
 combatLinks[#combatLinks+1]=P:GetAttributeChangedSignal(key):Connect(function()
  if running and gui.Parent then combatSignals(P.Character,os.clock()) end
 end)
end
combatLinks[#combatLinks+1]=game:GetService("RunService").Heartbeat:Connect(function(dt)
 if not running or not gui.Parent then return end
 elapsed=elapsed+dt;if elapsed<.10 then return end;elapsed=0
 combatFlag()
end)
combatFlag()
end
local retreat
local function mapUI() local w=PG:FindFirstChild("WorldUI");return w and w:FindFirstChild("Map") end
local function mapReady() local m=mapUI();return m and vis(m) and m end
local function closeMap()
 local m=mapReady()
 if m then
  local b=findButton(m,"X") or findButton(m,"Close")
  if b then click(b,1);task.wait(.2) end
 end
end
local function openMap()
 if mapReady() then return mapReady() end
 local hub=PG:FindFirstChild("DigiviceHub")
 for method=1,3 do
  check()
  local b=findButton(hub,"Map")
  if b and click(b,method) and waitFor(mapReady,1.6) then return mapReady() end
 end
 if VIM then pcall(function()VIM:SendKeyEvent(true,Enum.KeyCode.M,false,game);VIM:SendKeyEvent(false,Enum.KeyCode.M,false,game)end) end
 return waitFor(mapReady,2)
end
local function rowGo(m,title)
 local places=m and m:FindFirstChild("Places")
 local list=places and places:FindFirstChild("List")
 if not list then return nil end
 for _,row in ipairs(list:GetChildren()) do
  for _,v in ipairs(row:GetDescendants()) do
   if (v:IsA("TextLabel") or v:IsA("TextButton")) and norm(v.Text)==norm(title) and vis(v) then
    local b=row:FindFirstChild("Go",true) or findButton(row,"GO")
    if b and b:IsA("GuiButton") and vis(b) then return b end
   end
  end
 end
end
local lastGo=-100
local function requireClear()
 check()
 if combatClear() then return end
 closeMap()
 if not retreat() then
  note("COMBATE | nao liberado; nenhum GO enviado. Progresso salvo.")
  error("COMBATE_NAO_LIBERADO",0)
 end
end
local function go(tab,title)
 local method,interruptions=1,0
 while method<=3 do
  check()
  requireClear()
  local m=openMap()
  if not m then return false,"mapa nao abriu" end
  local b=rowGo(m,title)
  if not b then
   local t=findButton(m,tab)
   if t then click(t,method);b=waitFor(function() return rowGo(mapReady(),title) end,3) end
  end
  if not b then closeMap();return false,"GO nao encontrado" end
  while os.clock()-lastGo<4.5 do check();task.wait(.15) end
  if not combatClear() then
   interruptions=interruptions+1
   if interruptions>3 then closeMap();error("COMBATE_NAO_LIBERADO",0) end
   requireClear() -- close, retreat, then reacquire the current GO button
  else
   local before=pos()
   if not before then return false,"sem personagem" end
   lastGo=os.clock()
   click(b,method)
   local blocked=false
   local arrived=waitFor(function()
    local p=pos()
    if p and world(p)==world(before) and flatDist(p,before)>45 then return true end
    if combatFlag() then blocked=true;return true end
   end,5)
   closeMap()
   if blocked then requireClear() end
   if arrived and not blocked then task.wait(.65);return true end
   method=method+1
  end
 end
 return false,"sem deslocamento confirmado (ja perto ou bloqueado)"
end
-- Request streaming only; never assign CFrame or teleport the player to probes.
local function streamAt(q)
 if streamDisabled or streamPending then return false end
 streamPending=true
 local done,ok=false,false
 task.spawn(function()
  ok=pcall(function() P:RequestStreamAroundAsync(q,2) end)
  done=true;streamPending=false
 end)
 waitFor(function()return done end,3)
 if not done or not ok then streamDisabled=true;note("Streaming sob demanda indisponivel; usando apenas regioes visitadas.") end
 return done and ok
end
local explore
local function survey(title,region)
 burst(title,3)
 local p=pos();if not p then return end
 local enabled=true
 pcall(function() enabled=workspace.StreamingEnabled end)
 if not enabled then if explore then explore(title,region) end;return end
 if streamDisabled then if explore then explore(title,region) end;return end
 -- Bounded probes cover the area around an actual travel landing.
 for i=0,11 do
  check()
  local a=i<8 and i*math.pi/4 or (i-8)*math.pi/2
  local radius=i>=8 and 1400 or (i%2==0 and 450 or 850)
  local q=p+Vector3.new(math.cos(a)*radius,0,math.sin(a)*radius)
  if not streamAt(q) then if explore then explore(title,region) end;break end
  burst(title.." • setor "..(i+1).."/12",2)
 end
end
local function visit(tab,title,region)
 display("Viajando: "..title)
 local ok,why=go(tab,title)
 visits[#visits+1]=title.." | "..(ok and "GO CONFIRMADO" or tostring(why))
 if not ok then note(title..": "..tostring(why));burst(title.." • leitura local",2);return false end
 survey(title,region);return true
end
local function walk(point,tolerance,timeout)
 local c=P.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
 if not h then return false end
 local deadline=os.clock()+timeout
 repeat
  check()
  local p=pos();if not p or h.Health<=0 then return false end
  if flatDist(p,point)<=tolerance and math.abs(p.Y-point.Y)<=18 then h:MoveTo(p);return true end
  h:MoveTo(point)
  task.wait(.3)
 until os.clock()>=deadline
 local p=pos();if p then h:MoveTo(p) end
 return false
end
local function stopWalk()
 local c=P.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
 local p=pos();if h and p then h:MoveTo(p) end
end
-- Bounded physical survey of documented model locations, not random map probes.
-- Known positions from previous scans serve only as exploration anchors.
local function pathSegment(goal,region,tolerance,timeout,stopCheck)
 if stopCheck and stopCheck() then stopWalk();return true end
 local p=pos();local c=P.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
 if not p or not h or h.Health<=0 then return false end
 local delta=Vector3.new(goal.X-p.X,0,goal.Z-p.Z)
 if delta.Magnitude<(tolerance or 12) then return true end
 local near=p+delta.Unit*math.min(180,delta.Magnitude)
 local ok,hit=pcall(function()
  local rp=RaycastParams.new();rp.FilterType=Enum.RaycastFilterType.Exclude
  rp.FilterDescendantsInstances={c}
  rp.RespectCanCollide=true
  return workspace:Raycast(near+Vector3.new(0,65,0),Vector3.new(0,-130,0),rp)
 end)
 if not ok or not hit or hit.Normal.Y<.55 then return false end
 local origin=p
 local success,path=pcall(function()
  local pf=game:GetService("PathfindingService"):CreatePath({AgentRadius=3,AgentHeight=8,AgentCanJump=true,WaypointSpacing=12})
  pf:ComputeAsync(p,hit.Position+Vector3.new(0,4,0));return pf
 end)
 if not success or path.Status~=Enum.PathStatus.Success then return false end
 local deadline=os.clock()+(timeout or 14)
 local lastScan=os.clock()
 for i,wp in ipairs(path:GetWaypoints()) do
  check()
  if stopCheck and stopCheck() then stopWalk();return true end
  if i>1 then
   if wp.Action==Enum.PathWaypointAction.Jump then h.Jump=true end
   local untilAt=math.min(deadline,os.clock()+2.4)
   h:MoveTo(wp.Position)
   repeat
    check();task.wait(.1)
    if stopCheck and stopCheck() then stopWalk();return true end
    if not stopCheck and os.clock()-lastScan>=1.5 then snapshot();lastScan=os.clock() end
    local live=pos()
    if not live or world(live)~=world(origin) or h.Health<=0 then stopWalk();return false end
    if flatDist(live,wp.Position)<=5 and math.abs(live.Y-wp.Position.Y)<16 then break end
   until os.clock()>=untilAt
   if os.clock()>=deadline or not pos() or flatDist(pos(),wp.Position)>8 then stopWalk();return false end
  end
 end
 stopWalk();return pos() and flatDist(pos(),origin)>8
end
local cave={
 points={
  Vector3.new(1972.361328125,169.95497131347656,-3038.173583984375),
  Vector3.new(2075.977294921875,127.81121826171875,-3111.931640625),
  Vector3.new(2193.70361328125,128.02357482910156,-3184.40869140625)
 },
 names={"ENTRADA","INTERIOR","FARM"},
 phase=nil,next=1,retryAt=0,emptySince=nil,avoidUntil=0
}
function cave.projection(p,a,b)
 local seg=flat(b-a);local rel=flat(p-a)
 local t=rel:Dot(seg)/seg:Dot(seg)
 return t,(rel-seg*t).Magnitude
end
function cave.inside(p)
 if not p or math.abs(p.Y-cave.points[3].Y)>=20 then return false end
 local t,side=cave.projection(p,cave.points[2],cave.points[3])
 -- Corredor mais a area de spawn Paildramon, sem incluir a camada superior.
 return t>=-.10 and t<=2.7 and side<=150
end
function cave.slope(p)
 if not p or p.Y<108 or p.Y>=164 then return false end
 local t,side=cave.projection(p,cave.points[1],cave.points[2])
 return t>.06 and t<=1.15 and side<38
end
function cave.needsExit(p)
 return cave.inside(p) or cave.slope(p)
end
function cave.at(p,i)
 local target=cave.points[i]
 return p and flat(p-target).Magnitude<=8 and math.abs(p.Y-target.Y)<18
end
function cave.reset()
 cave.phase=nil;cave.next=1;cave.retryAt=0;cave.emptySince=nil
end

function cave.step(i,e,exiting)
 check()
 local p=pos();if not p then return false end
 local target=cave.points[i]
 if cave.at(p,i) then return true end
 display("MAGMA TUBE | Saindo: "..cave.names[i])
 local d=flat(target-p).Magnitude
 local seconds=math.min(70,math.max(14,d/11+10))
 if walk(target,8,seconds) and cave.at(pos(),i) then
  note("MAGMA TUBE | "..cave.names[i].." confirmado");return true
 end
 stopWalk();cave.retryAt=os.clock()+4;return false
end
function cave.exit(e)
 local p=pos()
 if not p then return false end
 if not cave.needsExit(p) then cave.reset();return true end
 if cave.phase~="exiting" then
  cave.phase="exiting";cave.retryAt=0
  if cave.inside(p) then
   cave.next=flat(p-cave.points[2]).Magnitude<=55 and 2 or 3
  else cave.next=1 end
 end
 if os.clock()<cave.retryAt then task.wait(.6);return false end
 for i=cave.next,1,-1 do
  cave.next=i
  if not cave.step(i,e,true) then return false end
  cave.next=i-1
 end
 if cave.needsExit(pos()) then cave.next=1;return false end
 cave.reset()
 note("MAGMA TUBE | saida pela entrada confirmada")
 return true
end

retreat=function()
  display("Saindo de combate antes do GO")
  note("COMBATE | recuo Auto Seal")
  stopWalk()
  if not autosOff() and #autoButtons()>0 then return false end
  if cave.needsExit(pos()) and not cave.exit() then return false end
  local untilAt=os.clock()+22
  repeat
   check();heal()
   if combatClear() then return true end
   local p=pos();if not p then return false end
   local nearest={}
   for _,i in ipairs(scanMobs()) do
    if i.world==world(p) and (flat(i.p-p)).Magnitude<160 then nearest[#nearest+1]=i.p end
   end
   local best,score
   for i=1,8 do
    local a=i*math.pi/4
    local d=p+Vector3.new(math.cos(a)*95,0,math.sin(a)*95)
    local s=200
    for _,q in ipairs(nearest) do s=math.min(s,flat(q-d).Magnitude) end
    if not best or s>score then best,score=d,s end
   end
   if #nearest>0 and best then
    if not pathSegment(best,nil,6,6,combatClear) then task.wait(.45) end
   else task.wait(.45) end
  until os.clock()>=untilAt
  stopWalk();return false
 end
explore=function(title,region)
 if not region or not regionNeeded(region) then return end
 local origin=pos();if not origin then return end
 for attempt=1,2 do
  check()
  local p=pos();if not p then break end
  local best,score
  local function offer(q,special)
   local d=flatDist(p,q)
   if world(q)~=world(p) or d<100 or d>1100 or flatDist(origin,q)>1400 then return end
   for _,v in ipairs(coverageVisited) do if flatDist(v,q)<170 and math.abs(v.Y-q.Y)<35 then return end end
   local value=(special and 1000 or 0)+math.min(d,600)-math.max(d-600,0)*.6
   if not score or value>score then best,score=q,value end
  end
  for _,v in ipairs(legacyHints) do if v.region==region and targets[v.key] then offer(v.p,true) end end
  for _,byRegion in pairs(spots) do for _,sp in ipairs(byRegion[region] or {}) do offer(sp.p,false) end end
  if not best then break end
  coverageVisited[#coverageVisited+1]=best
  display(title.." • explorando setor "..attempt.."/2")
  for _=1,5 do
   check()
   local q=pos();if not q or flatDist(q,best)<=25 then break end
   if not pathSegment(best,region) then break end
  end
  burst(title.." • setor visitado",2)
 end
end
local function gate(name)
 local g=workspace:FindFirstChild("VerdandiGates")
 g=g and g:FindFirstChild(name)
 return g and g:FindFirstChildWhichIsA("ProximityPrompt",true)
end
local function gatePos(pr)
 local v=pr and pr.Parent
 if not v then return end
 if v:IsA("Attachment") then return v.WorldPosition end
 if v:IsA("BasePart") then return v.Position end
 if v:IsA("Model") then return v:GetPivot().Position end
end
local function useGate(name,want)
 requireClear()
 local pr=waitFor(function()return gate(name)end,10)
 if not pr or not pr.Enabled then return false end
 local q=gatePos(pr)
 if not q or not walk(q,math.max(2,math.min(8,pr.MaxActivationDistance-2)),25) then return false end
 if not combatClear() then
  requireClear()
  if not walk(q,math.max(2,math.min(8,pr.MaxActivationDistance-2)),25) then return false end
 end
 if not combatClear() then requireClear();return false end
 if not pos() or (pos()-q).Magnitude>pr.MaxActivationDistance then return false end
 if type(fireproximityprompt)=="function" then pcall(fireproximityprompt,pr)
 else pcall(function()pr:InputHoldBegin();task.wait(pr.HoldDuration+.1);pr:InputHoldEnd()end) end
 return not not waitFor(function()return world(pos())==want end,12)
end
local function changeWorld(want)
 if world(pos())==want then return true end
 if want=="VERDANDI" and world(pos())=="BASE" then
  local spawn=Vector3.new(201.17,36.34,3827.60)
  if not pos() or flatDist(pos(),spawn)>35 then go("TOWNS","VILLAGE OF BEGINNING") end
  if not pos() or flatDist(pos(),spawn)>45 then return false end
  display("Caminho para Verdandi")
  for _,q in ipairs({Vector3.new(222.21,38.18,3987.99),Vector3.new(381.55,37.14,3973.13)}) do
   if not walk(q,5,30) then return false end
  end
  return useGate("HomeGate","VERDANDI")
 elseif want=="BASE" and world(pos())=="VERDANDI" then
  go("CAMP","ARK CAMP")
  return useGate("CampGate","BASE")
 end
 return false
end
local function scanWorld(w)
 if not worldNeeded(w) then return true end
 if world(pos())~=w and not changeWorld(w) then
  note("Mundo "..w.." nao confirmado. Entre manualmente e rode novamente.");return false
 end
 burst("Entrada "..w,4)
 if w=="BASE" then
  for _,v in ipairs(towns) do
   if regionNeeded(v[2]) then visit("TOWNS",v[1],v[2]) end
  end
 else
  if regionNeeded("VERDANDISERVER") or regionNeeded("VERDANDIDEPTHS") then
   visit("CAMP","ARK CAMP","VERDANDISERVER")
   -- Additional actual area names recovered from the existing Auto Quest routes.
   for _,title in ipairs({"THE UNDERNET","THE FURNACE","NULL HOLLOW","KNIGHT'S SUMMIT","THE WEB","GLITCH WASTES","DRIFTING RUINS","CINDER RIFT","SHATTERED SPIRES","BLACKMIRE"}) do
    if regionNeeded("VERDANDISERVER") or regionNeeded("VERDANDIDEPTHS") then visit("AREAS",title,"VERDANDISERVER") end
   end
   if regionNeeded("VERDANDIDEPTHS") then visit("AREAS","VERDANDI DEPTHS","VERDANDIDEPTHS") end
  end
 end
 return true
end
local function report()
 local f,n,d,seen=totals()
 local out={"=== SOVEREIGNS SPOT MAPPER V1.3 | INCREMENTAL ===",string.format("SEALS=%d/%d | SPOTS=%d | DENSOS_4+=%d | SNAPSHOTS=%d",f,#EXPECTED,n,d,snapshots),"FORMAT=SPOT | DIGIMON | REGIAO | X | Y | Z | VIVOS | RAIO_NECESSARIO | PISO | SEAL/EXTRA","COBERTURA=OBSERVADA; raio de agrupamento estimado 45 studs; RAIO_NECESSARIO e a distancia XZ ao mob mais distante; nao e alcance F confirmado"}
 local lines={}
 for k,byRegion in pairs(spots) do
  for r,list in pairs(byRegion) do
   for _,s in ipairs(list) do
    lines[#lines+1]=string.format("SPOT | %s | %s | %.2f | %.2f | %.2f | %d | %.2f | %s | %s",k,r,s.p.X,s.p.Y,s.p.Z,s.n,s.radius,s.floor and "PISO_OK" or "SEM_PISO",expected[k] and "SEAL" or "EXTRA")
   end
  end
 end
 table.sort(lines);for _,s in ipairs(lines) do out[#out+1]=s end
 out[#out+1]="SEEDS_CENTRALIZADOS="..initialFound.." | NOVOS_NESTA_RODADA="..math.max(0,f-initialFound)
 local missing={}
 for _,k in ipairs(EXPECTED) do if not seen[k] then missing[#missing+1]=k end end
 table.sort(missing);out[#out+1]="FALTAM | "..table.concat(missing,", ")
 for _,v in ipairs(visits) do out[#out+1]="VISITA | "..v end
 for _,v in ipairs(events) do out[#out+1]="INFO | "..v end
 return table.concat(out,"\n")
end
save=function()
 local data=report()
 if type(writefile)=="function" then pcall(writefile,RESUME_FILE,data) end
 return data
end
seed()
prepareTargets()
display("Catalogo anterior carregado • INICIAR")
copy.Activated:Connect(function()
 local data=save()
 local ok=type(setclipboard)=="function" and pcall(setclipboard,data)
 display(ok and "Log copiado • cole no chat" or "Clipboard indisponivel • arquivo/console")
 if not ok then print(data) end
end)
start.Activated:Connect(function()
 if busy then running=false;stopWalk();display("Parando; salvando parcial");return end
 prepareTargets()
 if initialFound>=#EXPECTED then display("Todos os seals mapeados • copie o log");return end
 busy=true;running=true;streamDisabled=false;start.Text="PARAR SCAN"
 task.spawn(function()
  local ok,err=pcall(function()
   startCombatMonitor()
   burst("Buscando somente especies faltantes",4)
   local w=world(pos())
   if w=="DG" then note("Saia da dungeon para mapear os mundos.");return end
   if w=="VERDANDI" then scanWorld("VERDANDI");scanWorld("BASE")
   else scanWorld("BASE");scanWorld("VERDANDI") end
  end)
  stopWalk();running=false;stopCombatMonitor();busy=false;start.Text="INICIAR SCAN"
  if not ok and tostring(err)~="SCAN_CANCELADO" then note(err) end
  save();display(ok and "Scan finalizado • copie o log" or (tostring(err)=="COMBATE_NAO_LIBERADO" and "Combate nao liberado • reinicie" or "Scan interrompido • copie o log"))
 end)
end)
