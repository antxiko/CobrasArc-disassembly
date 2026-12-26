# El mundo

[![el mapa](../imagenes/mapa_peq.png)](../imagenes/mapa.png)

*Las 68 localidades en su sitio, con sus salidas; al pinchar, a su tamaño. El mapa lo hemos montado nosotros con los datos del juego (0x170A).*

Las 56 primeras forman un rectángulo de siete por ocho. Las otras doce son los interiores del Templo Mágico y del castillo. Muchos caminos son **solo de ida**.

## Cada partida es distinta

- Se empieza en Hyrga, Greystone o Vendha, al azar.
- La copa, el reloj, el sílex y la espada cambian de sitio: hay 22 repartos posibles (0x16F1), en las localidades 1, 5, 18, 24, 36, 40, 45, 61 y 63.
- La balsa está siempre en la 38, y la llave la da Dragora.

Eso hace 66 comienzos distintos, y **todos tienen solución**: lo ha comprobado un programa que recorre el juego (`tools/explora.py`).

## Localidad a localidad

| | | |
|---|---|---|
| **0** caverna <img src="../imagenes/localidad_00.png" width="256" alt="0"> S 7<br>*Servax* | **1** corredor <img src="../imagenes/localidad_01.png" width="256" alt="1"> S 8, O 0, E 2<br>*quizá un objeto* | **2** corredor <img src="../imagenes/localidad_02.png" width="256" alt="2"> O 1 |
| **3** el Arca de la Cobra <img src="../imagenes/localidad_03.png" width="256" alt="3"> ninguna<br>*el Arca* | **4** pozo de lodo <img src="../imagenes/localidad_04.png" width="256" alt="4"> E 5<br>*muerte* | **5** corredor <img src="../imagenes/localidad_05.png" width="256" alt="5"> O 4, E 6<br>*quizá un objeto* |
| **6** corredor del Príncipe Cobra <img src="../imagenes/localidad_06.png" width="256" alt="6"> S 13<br>*el Príncipe Cobra* | **7** corredor <img src="../imagenes/localidad_07.png" width="256" alt="7"> S 14, E 8<br>*Servax* | **8** pozo de lodo <img src="../imagenes/localidad_08.png" width="256" alt="8"> ninguna<br>*muerte* |
| **9** corredor <img src="../imagenes/localidad_09.png" width="256" alt="9"> N 2, O 8, E 10<br>*Graudler* | **10** TEMPLO COBRA <img src="../imagenes/localidad_10.png" width="256" alt="10"> S 17, ENTRAR 3<br>*un dragón* | **11** pozo de lodo <img src="../imagenes/localidad_11.png" width="256" alt="11"> ninguna<br>*muerte* |
| **12** corredor <img src="../imagenes/localidad_12.png" width="256" alt="12"> N 5, S 19, O 11 | **13** caverna <img src="../imagenes/localidad_13.png" width="256" alt="13"> N 6, O 12 | **14** caverna <img src="../imagenes/localidad_14.png" width="256" alt="14"> E 15 |
| **15** corredor <img src="../imagenes/localidad_15.png" width="256" alt="15"> N 8, E 16<br>*Dragora* | **16** corredor <img src="../imagenes/localidad_16.png" width="256" alt="16"> N 9, E 17<br>*Gurka* | **17** CASTILLO <img src="../imagenes/localidad_17.png" width="256" alt="17"> N 10, S 24, ENTRAR 62 |
| **18** caverna <img src="../imagenes/localidad_18.png" width="256" alt="18"> O 17, E 19<br>*quizá un objeto* | **19** corredor <img src="../imagenes/localidad_19.png" width="256" alt="19"> N 12, S 26, E 20 | **20** TEMPLO MÁGICO <img src="../imagenes/localidad_20.png" width="256" alt="20"> N 13, S 27, ENTRAR 56 |
| **21** corredor <img src="../imagenes/localidad_21.png" width="256" alt="21"> N 14, E 22 | **22** corredor <img src="../imagenes/localidad_22.png" width="256" alt="22"> O 21, E 23 | **23** corredor <img src="../imagenes/localidad_23.png" width="256" alt="23"> O 22, E 24 |
| **24** corredor <img src="../imagenes/localidad_24.png" width="256" alt="24"> O 23, E 25<br>*quizá un objeto* | **25** corredor <img src="../imagenes/localidad_25.png" width="256" alt="25"> N 18, O 24, E 26<br>*Dragora* | **26** corredor <img src="../imagenes/localidad_26.png" width="256" alt="26"> N 19, O 25, E 27 |
| **27** caverna del Hechicero <img src="../imagenes/localidad_27.png" width="256" alt="27"> O 26<br>*el Hechicero* | **28** mar <img src="../imagenes/localidad_28.png" width="256" alt="28"> N 21, E 29<br>*muerte sin la balsa* | **29** mar, temporal <img src="../imagenes/localidad_29.png" width="256" alt="29"> O 28, E 30<br>*muerte sin la balsa* |
| **30** mar <img src="../imagenes/localidad_30.png" width="256" alt="30"> O 29, E 31<br>*muerte sin la balsa* | **31** mar, temporal <img src="../imagenes/localidad_31.png" width="256" alt="31"> O 30, E 32<br>*muerte sin la balsa* | **32** mar <img src="../imagenes/localidad_32.png" width="256" alt="32"> O 31, E 33<br>*muerte sin la balsa* |
| **33** te hundes <img src="../imagenes/localidad_33.png" width="256" alt="33"> ninguna<br>*muerte* | **34** mar, temporal <img src="../imagenes/localidad_34.png" width="256" alt="34"> O 33<br>*muerte sin la balsa* | **35** cordillera <img src="../imagenes/localidad_35.png" width="256" alt="35"> N 28, S 42, E 36 |
| **36** cordillera <img src="../imagenes/localidad_36.png" width="256" alt="36"> N 29, O 35, E 37<br>*quizá un objeto* | **37** cordillera <img src="../imagenes/localidad_37.png" width="256" alt="37"> N 30, S 44, O 36, E 38 | **38** orilla <img src="../imagenes/localidad_38.png" width="256" alt="38"> N 31, O 37, E 39<br>*la balsa* |
| **39** cordillera <img src="../imagenes/localidad_39.png" width="256" alt="39"> N 32, O 38, E 40 | **40** cordillera <img src="../imagenes/localidad_40.png" width="256" alt="40"> O 39, E 41<br>*quizá un objeto, usar la balsa lleva a la 33* | **41** desierto <img src="../imagenes/localidad_41.png" width="256" alt="41"> N 34, S 48, O 40 |
| **42** cordillera <img src="../imagenes/localidad_42.png" width="256" alt="42"> N 35, S 49, E 43 | **43** mar, temporal <img src="../imagenes/localidad_43.png" width="256" alt="43"> N 36, S 50<br>*muerte sin la balsa* | **44** cordillera <img src="../imagenes/localidad_44.png" width="256" alt="44"> N 37, S 51, O 43, E 45 |
| **45** cordillera <img src="../imagenes/localidad_45.png" width="256" alt="45"> O 44, E 46<br>*quizá un objeto* | **46** desierto <img src="../imagenes/localidad_46.png" width="256" alt="46"> S 53, O 45, E 47 | **47** mar <img src="../imagenes/localidad_47.png" width="256" alt="47"> N 40, S 54<br>*muerte sin la balsa* |
| **48** desierto <img src="../imagenes/localidad_48.png" width="256" alt="48"> N 41, O 47 | **49** HYRGA <img src="../imagenes/localidad_49.png" width="256" alt="49"> N 42, E 50<br>*se puede empezar aquí* | **50** mar <img src="../imagenes/localidad_50.png" width="256" alt="50"> N 43, E 51<br>*muerte sin la balsa* |
| **51** te hundes <img src="../imagenes/localidad_51.png" width="256" alt="51"> ninguna<br>*muerte* | **52** GREYSTONE <img src="../imagenes/localidad_52.png" width="256" alt="52"> O 51, E 53<br>*se puede empezar aquí* | **53** desierto <img src="../imagenes/localidad_53.png" width="256" alt="53"> N 46, O 52, E 54 |
| **54** mar, temporal <img src="../imagenes/localidad_54.png" width="256" alt="54"> N 47<br>*muerte sin la balsa* | **55** VENDHA <img src="../imagenes/localidad_55.png" width="256" alt="55"> N 48, O 54<br>*se puede empezar aquí* | **56** en el templo <img src="../imagenes/localidad_56.png" width="256" alt="56"> E 57, SALIR 20 |
| **57** corredor <img src="../imagenes/localidad_57.png" width="256" alt="57"> S 59<br>*Gurka* | **58** corredor <img src="../imagenes/localidad_58.png" width="256" alt="58"> N 56<br>*Sivilix* | **59** corredor <img src="../imagenes/localidad_59.png" width="256" alt="59"> S 61 |
| **60** corredor <img src="../imagenes/localidad_60.png" width="256" alt="60"> N 58 | **61** caverna <img src="../imagenes/localidad_61.png" width="256" alt="61"> O 60<br>*quizá un objeto* | **62** en el castillo <img src="../imagenes/localidad_62.png" width="256" alt="62"> S 64, SALIR 17 |
| **63** corredor <img src="../imagenes/localidad_63.png" width="256" alt="63"> O 62<br>*quizá un objeto* | **64** corredor <img src="../imagenes/localidad_64.png" width="256" alt="64"> S 66, E 65<br>*Gurka* | **65** corredor <img src="../imagenes/localidad_65.png" width="256" alt="65"> N 63, S 67<br>*Sivilix* |
| **66** caverna del dragón <img src="../imagenes/localidad_66.png" width="256" alt="66"> N 64<br>*un dragón* | **67** pozo de lodo <img src="../imagenes/localidad_67.png" width="256" alt="67"> N 65<br>*muerte* |  |

## Las que cambian

![el Príncipe Cobra, muerto](../imagenes/localidad_06_principe_muerto.png)

*La 6, con el Príncipe Cobra muerto.*

![la puerta del templo](../imagenes/localidad_10_dragon_muerto.png)

![la puerta, abierta](../imagenes/localidad_10_puerta_abierta.png)

![la puerta de cerca](../imagenes/escena_puerta_abierta.png)

*La 10, el Templo Cobra: con el dragón muerto, y con la puerta abierta.*

![el Hechicero, muerto](../imagenes/localidad_27_hechicero_muerto.png)

*La 27, con el Hechicero muerto.*

![el dragón del castillo, muerto](../imagenes/localidad_66_dragon_muerto.png)

*La 66, con el dragón muerto.*
