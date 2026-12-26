# The world

[![the map](imagenes/mapa_en_peq.png)](imagenes/mapa_en.png)

*The 68 places in position, with their exits; click for full size. We put the map together from the game's data (0x170A).*

The first 56 form a rectangle of seven by eight. The other twelve are the insides of the Magic Temple and of the castle. Many paths are **one-way**.

## Every game is different

- You start in Hyrga, Greystone or Vendha, at random.
- The cup, the hourglass, the flint and the sword change places: there are 22 possible layouts (0x16F1), over places 1, 5, 18, 24, 36, 40, 45, 61 and 63.
- The raft is always at 38, and Dragora gives the key.

That makes 66 different beginnings, and **all of them can be solved**: a program that walks through the game has checked it (`tools/explora.py`).

## Place by place

| | | |
|---|---|---|
| **0** cavern <img src="imagenes/localidad_00.png" width="256" alt="0"> S 7<br>*Servax* | **1** corridor <img src="imagenes/localidad_01.png" width="256" alt="1"> S 8, W 0, E 2<br>*perhaps an object* | **2** corridor <img src="imagenes/localidad_02.png" width="256" alt="2"> W 1 |
| **3** the Ark of the Cobra <img src="imagenes/localidad_03.png" width="256" alt="3"> none<br>*the Ark* | **4** mud pit <img src="imagenes/localidad_04.png" width="256" alt="4"> E 5<br>*death* | **5** corridor <img src="imagenes/localidad_05.png" width="256" alt="5"> W 4, E 6<br>*perhaps an object* |
| **6** Prince Cobra's corridor <img src="imagenes/localidad_06.png" width="256" alt="6"> S 13<br>*Prince Cobra* | **7** corridor <img src="imagenes/localidad_07.png" width="256" alt="7"> S 14, E 8<br>*Servax* | **8** mud pit <img src="imagenes/localidad_08.png" width="256" alt="8"> none<br>*death* |
| **9** corridor <img src="imagenes/localidad_09.png" width="256" alt="9"> N 2, W 8, E 10<br>*Graudler* | **10** COBRA TEMPLE <img src="imagenes/localidad_10.png" width="256" alt="10"> S 17, ENTER 3<br>*a dragon* | **11** mud pit <img src="imagenes/localidad_11.png" width="256" alt="11"> none<br>*death* |
| **12** corridor <img src="imagenes/localidad_12.png" width="256" alt="12"> N 5, S 19, W 11 | **13** cavern <img src="imagenes/localidad_13.png" width="256" alt="13"> N 6, W 12 | **14** cavern <img src="imagenes/localidad_14.png" width="256" alt="14"> E 15 |
| **15** corridor <img src="imagenes/localidad_15.png" width="256" alt="15"> N 8, E 16<br>*Dragora* | **16** corridor <img src="imagenes/localidad_16.png" width="256" alt="16"> N 9, E 17<br>*Gurka* | **17** CASTLE <img src="imagenes/localidad_17.png" width="256" alt="17"> N 10, S 24, ENTER 62 |
| **18** cavern <img src="imagenes/localidad_18.png" width="256" alt="18"> W 17, E 19<br>*perhaps an object* | **19** corridor <img src="imagenes/localidad_19.png" width="256" alt="19"> N 12, S 26, E 20 | **20** MAGIC TEMPLE <img src="imagenes/localidad_20.png" width="256" alt="20"> N 13, S 27, ENTER 56 |
| **21** corridor <img src="imagenes/localidad_21.png" width="256" alt="21"> N 14, E 22 | **22** corridor <img src="imagenes/localidad_22.png" width="256" alt="22"> W 21, E 23 | **23** corridor <img src="imagenes/localidad_23.png" width="256" alt="23"> W 22, E 24 |
| **24** corridor <img src="imagenes/localidad_24.png" width="256" alt="24"> W 23, E 25<br>*perhaps an object* | **25** corridor <img src="imagenes/localidad_25.png" width="256" alt="25"> N 18, W 24, E 26<br>*Dragora* | **26** corridor <img src="imagenes/localidad_26.png" width="256" alt="26"> N 19, W 25, E 27 |
| **27** the Sorcerer's cavern <img src="imagenes/localidad_27.png" width="256" alt="27"> W 26<br>*the Sorcerer* | **28** sea <img src="imagenes/localidad_28.png" width="256" alt="28"> N 21, E 29<br>*death without the raft* | **29** sea, storm <img src="imagenes/localidad_29.png" width="256" alt="29"> W 28, E 30<br>*death without the raft* |
| **30** sea <img src="imagenes/localidad_30.png" width="256" alt="30"> W 29, E 31<br>*death without the raft* | **31** sea, storm <img src="imagenes/localidad_31.png" width="256" alt="31"> W 30, E 32<br>*death without the raft* | **32** sea <img src="imagenes/localidad_32.png" width="256" alt="32"> W 31, E 33<br>*death without the raft* |
| **33** you sink <img src="imagenes/localidad_33.png" width="256" alt="33"> none<br>*death* | **34** sea, storm <img src="imagenes/localidad_34.png" width="256" alt="34"> W 33<br>*death without the raft* | **35** mountains <img src="imagenes/localidad_35.png" width="256" alt="35"> N 28, S 42, E 36 |
| **36** mountains <img src="imagenes/localidad_36.png" width="256" alt="36"> N 29, W 35, E 37<br>*perhaps an object* | **37** mountains <img src="imagenes/localidad_37.png" width="256" alt="37"> N 30, S 44, W 36, E 38 | **38** shore <img src="imagenes/localidad_38.png" width="256" alt="38"> N 31, W 37, E 39<br>*the raft* |
| **39** mountains <img src="imagenes/localidad_39.png" width="256" alt="39"> N 32, W 38, E 40 | **40** mountains <img src="imagenes/localidad_40.png" width="256" alt="40"> W 39, E 41<br>*perhaps an object; using the raft leads to 33* | **41** desert <img src="imagenes/localidad_41.png" width="256" alt="41"> N 34, S 48, W 40 |
| **42** mountains <img src="imagenes/localidad_42.png" width="256" alt="42"> N 35, S 49, E 43 | **43** sea, storm <img src="imagenes/localidad_43.png" width="256" alt="43"> N 36, S 50<br>*death without the raft* | **44** mountains <img src="imagenes/localidad_44.png" width="256" alt="44"> N 37, S 51, W 43, E 45 |
| **45** mountains <img src="imagenes/localidad_45.png" width="256" alt="45"> W 44, E 46<br>*perhaps an object* | **46** desert <img src="imagenes/localidad_46.png" width="256" alt="46"> S 53, W 45, E 47 | **47** sea <img src="imagenes/localidad_47.png" width="256" alt="47"> N 40, S 54<br>*death without the raft* |
| **48** desert <img src="imagenes/localidad_48.png" width="256" alt="48"> N 41, W 47 | **49** HYRGA <img src="imagenes/localidad_49.png" width="256" alt="49"> N 42, E 50<br>*you may start here* | **50** sea <img src="imagenes/localidad_50.png" width="256" alt="50"> N 43, E 51<br>*death without the raft* |
| **51** you sink <img src="imagenes/localidad_51.png" width="256" alt="51"> none<br>*death* | **52** GREYSTONE <img src="imagenes/localidad_52.png" width="256" alt="52"> W 51, E 53<br>*you may start here* | **53** desert <img src="imagenes/localidad_53.png" width="256" alt="53"> N 46, W 52, E 54 |
| **54** sea, storm <img src="imagenes/localidad_54.png" width="256" alt="54"> N 47<br>*death without the raft* | **55** VENDHA <img src="imagenes/localidad_55.png" width="256" alt="55"> N 48, W 54<br>*you may start here* | **56** in the temple <img src="imagenes/localidad_56.png" width="256" alt="56"> E 57, EXIT 20 |
| **57** corridor <img src="imagenes/localidad_57.png" width="256" alt="57"> S 59<br>*Gurka* | **58** corridor <img src="imagenes/localidad_58.png" width="256" alt="58"> N 56<br>*Sivilix* | **59** corridor <img src="imagenes/localidad_59.png" width="256" alt="59"> S 61 |
| **60** corridor <img src="imagenes/localidad_60.png" width="256" alt="60"> N 58 | **61** cavern <img src="imagenes/localidad_61.png" width="256" alt="61"> W 60<br>*perhaps an object* | **62** in the castle <img src="imagenes/localidad_62.png" width="256" alt="62"> S 64, EXIT 17 |
| **63** corridor <img src="imagenes/localidad_63.png" width="256" alt="63"> W 62<br>*perhaps an object* | **64** corridor <img src="imagenes/localidad_64.png" width="256" alt="64"> S 66, E 65<br>*Gurka* | **65** corridor <img src="imagenes/localidad_65.png" width="256" alt="65"> N 63, S 67<br>*Sivilix* |
| **66** the dragon's cavern <img src="imagenes/localidad_66.png" width="256" alt="66"> N 64<br>*a dragon* | **67** mud pit <img src="imagenes/localidad_67.png" width="256" alt="67"> N 65<br>*death* |  |

## Those that change

![Prince Cobra, dead](imagenes/localidad_06_principe_muerto.png)

*Number 6, with Prince Cobra dead.*

![the temple door](imagenes/localidad_10_dragon_muerto.png)

![the door, open](imagenes/localidad_10_puerta_abierta.png)

![the door close up](imagenes/escena_puerta_abierta.png)

*Number 10, the Cobra Temple: with the dragon dead, and with the door open.*

![the Sorcerer, dead](imagenes/localidad_27_hechicero_muerto.png)

*Number 27, with the Sorcerer dead.*

![the castle dragon, dead](imagenes/localidad_66_dragon_muerto.png)

*Number 66, with the dragon dead.*
