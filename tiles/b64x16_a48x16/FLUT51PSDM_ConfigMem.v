module FLUT51PSDM_ConfigMem
    #(
`ifdef EMULATION
        parameter [1503:0] Emulate_Bitstream=1504'b0,
`endif
        parameter MaxFramesPerCol=20,
        parameter FrameBitsPerRow=32,
        parameter NoConfigBits=1128
    )
    (
        input  [FrameBitsPerRow - 1:0] FrameData,
        input  [MaxFramesPerCol - 1:0] FrameStrobe,
        output  [NoConfigBits - 1:0] ConfigBits,
        output  [NoConfigBits - 1:0] ConfigBits_N
    );

wire DecodedFrameStrobe_11;
wire DecodedFrameStrobe_12;
wire DecodedFrameStrobe_13;
wire DecodedFrameStrobe_14;
wire DecodedFrameStrobe_15;
wire DecodedFrameStrobe_16;
wire DecodedFrameStrobe_17;
wire DecodedFrameStrobe_18;
wire DecodedFrameStrobe_19;
wire DecodedFrameStrobe_20;
wire DecodedFrameStrobe_21;
wire DecodedFrameStrobe_22;
wire DecodedFrameStrobe_23;
wire DecodedFrameStrobe_24;
wire DecodedFrameStrobe_25;
wire DecodedFrameStrobe_26;
wire DecodedFrameStrobe_27;
wire DecodedFrameStrobe_28;
wire DecodedFrameStrobe_29;
wire DecodedFrameStrobe_30;
wire DecodedFrameStrobe_31;
wire DecodedFrameStrobe_32;
wire DecodedFrameStrobe_33;
wire DecodedFrameStrobe_34;
wire DecodedFrameStrobe_35;
`ifdef EMULATION
assign ConfigBits[1127] = Emulate_Bitstream[31];
assign ConfigBits[1126] = Emulate_Bitstream[30];
assign ConfigBits[1125] = Emulate_Bitstream[29];
assign ConfigBits[1124] = Emulate_Bitstream[28];
assign ConfigBits[1123] = Emulate_Bitstream[27];
assign ConfigBits[1122] = Emulate_Bitstream[26];
assign ConfigBits[1121] = Emulate_Bitstream[25];
assign ConfigBits[1120] = Emulate_Bitstream[24];
assign ConfigBits[1119] = Emulate_Bitstream[23];
assign ConfigBits[1118] = Emulate_Bitstream[22];
assign ConfigBits[1117] = Emulate_Bitstream[21];
assign ConfigBits[1116] = Emulate_Bitstream[20];
assign ConfigBits[1115] = Emulate_Bitstream[19];
assign ConfigBits[1114] = Emulate_Bitstream[18];
assign ConfigBits[1113] = Emulate_Bitstream[17];
assign ConfigBits[1112] = Emulate_Bitstream[16];
assign ConfigBits[1111] = Emulate_Bitstream[15];
assign ConfigBits[1110] = Emulate_Bitstream[14];
assign ConfigBits[1109] = Emulate_Bitstream[13];
assign ConfigBits[1108] = Emulate_Bitstream[12];
assign ConfigBits[1107] = Emulate_Bitstream[11];
assign ConfigBits[1106] = Emulate_Bitstream[10];
assign ConfigBits[1105] = Emulate_Bitstream[9];
assign ConfigBits[1104] = Emulate_Bitstream[8];
assign ConfigBits[1103] = Emulate_Bitstream[7];
assign ConfigBits[1102] = Emulate_Bitstream[6];
assign ConfigBits[1101] = Emulate_Bitstream[5];
assign ConfigBits[1100] = Emulate_Bitstream[4];
assign ConfigBits[1099] = Emulate_Bitstream[3];
assign ConfigBits[1098] = Emulate_Bitstream[2];
assign ConfigBits[1097] = Emulate_Bitstream[1];
assign ConfigBits[1096] = Emulate_Bitstream[0];
assign ConfigBits[1095] = Emulate_Bitstream[63];
assign ConfigBits[1094] = Emulate_Bitstream[62];
assign ConfigBits[1093] = Emulate_Bitstream[61];
assign ConfigBits[1092] = Emulate_Bitstream[60];
assign ConfigBits[1091] = Emulate_Bitstream[59];
assign ConfigBits[1090] = Emulate_Bitstream[58];
assign ConfigBits[1089] = Emulate_Bitstream[57];
assign ConfigBits[1088] = Emulate_Bitstream[56];
assign ConfigBits[1087] = Emulate_Bitstream[55];
assign ConfigBits[1086] = Emulate_Bitstream[54];
assign ConfigBits[1085] = Emulate_Bitstream[53];
assign ConfigBits[1084] = Emulate_Bitstream[52];
assign ConfigBits[1083] = Emulate_Bitstream[51];
assign ConfigBits[1082] = Emulate_Bitstream[50];
assign ConfigBits[1081] = Emulate_Bitstream[49];
assign ConfigBits[1080] = Emulate_Bitstream[48];
assign ConfigBits[1079] = Emulate_Bitstream[47];
assign ConfigBits[1078] = Emulate_Bitstream[46];
assign ConfigBits[1077] = Emulate_Bitstream[45];
assign ConfigBits[1076] = Emulate_Bitstream[44];
assign ConfigBits[1075] = Emulate_Bitstream[43];
assign ConfigBits[1074] = Emulate_Bitstream[42];
assign ConfigBits[1073] = Emulate_Bitstream[41];
assign ConfigBits[1072] = Emulate_Bitstream[40];
assign ConfigBits[1071] = Emulate_Bitstream[39];
assign ConfigBits[1070] = Emulate_Bitstream[38];
assign ConfigBits[1069] = Emulate_Bitstream[37];
assign ConfigBits[1068] = Emulate_Bitstream[36];
assign ConfigBits[1067] = Emulate_Bitstream[35];
assign ConfigBits[1066] = Emulate_Bitstream[34];
assign ConfigBits[1065] = Emulate_Bitstream[33];
assign ConfigBits[1064] = Emulate_Bitstream[32];
assign ConfigBits[1063] = Emulate_Bitstream[95];
assign ConfigBits[1062] = Emulate_Bitstream[94];
assign ConfigBits[1061] = Emulate_Bitstream[93];
assign ConfigBits[1060] = Emulate_Bitstream[92];
assign ConfigBits[1059] = Emulate_Bitstream[91];
assign ConfigBits[1058] = Emulate_Bitstream[90];
assign ConfigBits[1057] = Emulate_Bitstream[89];
assign ConfigBits[1056] = Emulate_Bitstream[88];
assign ConfigBits[1055] = Emulate_Bitstream[87];
assign ConfigBits[1054] = Emulate_Bitstream[86];
assign ConfigBits[1053] = Emulate_Bitstream[85];
assign ConfigBits[1052] = Emulate_Bitstream[84];
assign ConfigBits[1051] = Emulate_Bitstream[83];
assign ConfigBits[1050] = Emulate_Bitstream[82];
assign ConfigBits[1049] = Emulate_Bitstream[81];
assign ConfigBits[1048] = Emulate_Bitstream[80];
assign ConfigBits[1047] = Emulate_Bitstream[79];
assign ConfigBits[1046] = Emulate_Bitstream[78];
assign ConfigBits[1045] = Emulate_Bitstream[77];
assign ConfigBits[1044] = Emulate_Bitstream[76];
assign ConfigBits[1043] = Emulate_Bitstream[75];
assign ConfigBits[1042] = Emulate_Bitstream[74];
assign ConfigBits[1041] = Emulate_Bitstream[73];
assign ConfigBits[1040] = Emulate_Bitstream[72];
assign ConfigBits[1039] = Emulate_Bitstream[71];
assign ConfigBits[1038] = Emulate_Bitstream[70];
assign ConfigBits[1037] = Emulate_Bitstream[69];
assign ConfigBits[1036] = Emulate_Bitstream[68];
assign ConfigBits[1035] = Emulate_Bitstream[67];
assign ConfigBits[1034] = Emulate_Bitstream[66];
assign ConfigBits[1033] = Emulate_Bitstream[65];
assign ConfigBits[1032] = Emulate_Bitstream[64];
assign ConfigBits[1031] = Emulate_Bitstream[127];
assign ConfigBits[1030] = Emulate_Bitstream[126];
assign ConfigBits[1029] = Emulate_Bitstream[125];
assign ConfigBits[1028] = Emulate_Bitstream[124];
assign ConfigBits[1027] = Emulate_Bitstream[123];
assign ConfigBits[1026] = Emulate_Bitstream[122];
assign ConfigBits[1025] = Emulate_Bitstream[121];
assign ConfigBits[1024] = Emulate_Bitstream[120];
assign ConfigBits[1023] = Emulate_Bitstream[119];
assign ConfigBits[1022] = Emulate_Bitstream[118];
assign ConfigBits[1021] = Emulate_Bitstream[117];
assign ConfigBits[1020] = Emulate_Bitstream[116];
assign ConfigBits[1019] = Emulate_Bitstream[115];
assign ConfigBits[1018] = Emulate_Bitstream[114];
assign ConfigBits[1017] = Emulate_Bitstream[113];
assign ConfigBits[1016] = Emulate_Bitstream[112];
assign ConfigBits[1015] = Emulate_Bitstream[111];
assign ConfigBits[1014] = Emulate_Bitstream[110];
assign ConfigBits[1013] = Emulate_Bitstream[109];
assign ConfigBits[1012] = Emulate_Bitstream[108];
assign ConfigBits[1011] = Emulate_Bitstream[107];
assign ConfigBits[1010] = Emulate_Bitstream[106];
assign ConfigBits[1009] = Emulate_Bitstream[105];
assign ConfigBits[1008] = Emulate_Bitstream[104];
assign ConfigBits[1007] = Emulate_Bitstream[103];
assign ConfigBits[1006] = Emulate_Bitstream[102];
assign ConfigBits[1005] = Emulate_Bitstream[101];
assign ConfigBits[1004] = Emulate_Bitstream[100];
assign ConfigBits[1003] = Emulate_Bitstream[99];
assign ConfigBits[1002] = Emulate_Bitstream[98];
assign ConfigBits[1001] = Emulate_Bitstream[97];
assign ConfigBits[1000] = Emulate_Bitstream[96];
assign ConfigBits[999] = Emulate_Bitstream[159];
assign ConfigBits[998] = Emulate_Bitstream[158];
assign ConfigBits[997] = Emulate_Bitstream[157];
assign ConfigBits[996] = Emulate_Bitstream[156];
assign ConfigBits[995] = Emulate_Bitstream[155];
assign ConfigBits[994] = Emulate_Bitstream[154];
assign ConfigBits[993] = Emulate_Bitstream[153];
assign ConfigBits[992] = Emulate_Bitstream[152];
assign ConfigBits[991] = Emulate_Bitstream[151];
assign ConfigBits[990] = Emulate_Bitstream[150];
assign ConfigBits[989] = Emulate_Bitstream[149];
assign ConfigBits[988] = Emulate_Bitstream[148];
assign ConfigBits[987] = Emulate_Bitstream[147];
assign ConfigBits[986] = Emulate_Bitstream[146];
assign ConfigBits[985] = Emulate_Bitstream[145];
assign ConfigBits[984] = Emulate_Bitstream[144];
assign ConfigBits[983] = Emulate_Bitstream[143];
assign ConfigBits[982] = Emulate_Bitstream[142];
assign ConfigBits[981] = Emulate_Bitstream[141];
assign ConfigBits[980] = Emulate_Bitstream[140];
assign ConfigBits[979] = Emulate_Bitstream[139];
assign ConfigBits[978] = Emulate_Bitstream[138];
assign ConfigBits[977] = Emulate_Bitstream[137];
assign ConfigBits[976] = Emulate_Bitstream[136];
assign ConfigBits[975] = Emulate_Bitstream[135];
assign ConfigBits[974] = Emulate_Bitstream[134];
assign ConfigBits[973] = Emulate_Bitstream[133];
assign ConfigBits[972] = Emulate_Bitstream[132];
assign ConfigBits[971] = Emulate_Bitstream[131];
assign ConfigBits[970] = Emulate_Bitstream[130];
assign ConfigBits[969] = Emulate_Bitstream[129];
assign ConfigBits[968] = Emulate_Bitstream[128];
assign ConfigBits[967] = Emulate_Bitstream[191];
assign ConfigBits[966] = Emulate_Bitstream[190];
assign ConfigBits[965] = Emulate_Bitstream[189];
assign ConfigBits[964] = Emulate_Bitstream[188];
assign ConfigBits[963] = Emulate_Bitstream[187];
assign ConfigBits[962] = Emulate_Bitstream[186];
assign ConfigBits[961] = Emulate_Bitstream[185];
assign ConfigBits[960] = Emulate_Bitstream[184];
assign ConfigBits[959] = Emulate_Bitstream[183];
assign ConfigBits[958] = Emulate_Bitstream[182];
assign ConfigBits[957] = Emulate_Bitstream[181];
assign ConfigBits[956] = Emulate_Bitstream[180];
assign ConfigBits[955] = Emulate_Bitstream[179];
assign ConfigBits[954] = Emulate_Bitstream[178];
assign ConfigBits[953] = Emulate_Bitstream[177];
assign ConfigBits[952] = Emulate_Bitstream[176];
assign ConfigBits[951] = Emulate_Bitstream[175];
assign ConfigBits[950] = Emulate_Bitstream[174];
assign ConfigBits[949] = Emulate_Bitstream[173];
assign ConfigBits[948] = Emulate_Bitstream[172];
assign ConfigBits[947] = Emulate_Bitstream[171];
assign ConfigBits[946] = Emulate_Bitstream[170];
assign ConfigBits[945] = Emulate_Bitstream[169];
assign ConfigBits[944] = Emulate_Bitstream[168];
assign ConfigBits[943] = Emulate_Bitstream[167];
assign ConfigBits[942] = Emulate_Bitstream[166];
assign ConfigBits[941] = Emulate_Bitstream[165];
assign ConfigBits[940] = Emulate_Bitstream[164];
assign ConfigBits[939] = Emulate_Bitstream[163];
assign ConfigBits[938] = Emulate_Bitstream[162];
assign ConfigBits[937] = Emulate_Bitstream[161];
assign ConfigBits[936] = Emulate_Bitstream[160];
assign ConfigBits[935] = Emulate_Bitstream[223];
assign ConfigBits[934] = Emulate_Bitstream[222];
assign ConfigBits[933] = Emulate_Bitstream[221];
assign ConfigBits[932] = Emulate_Bitstream[220];
assign ConfigBits[931] = Emulate_Bitstream[219];
assign ConfigBits[930] = Emulate_Bitstream[218];
assign ConfigBits[929] = Emulate_Bitstream[217];
assign ConfigBits[928] = Emulate_Bitstream[216];
assign ConfigBits[927] = Emulate_Bitstream[215];
assign ConfigBits[926] = Emulate_Bitstream[214];
assign ConfigBits[925] = Emulate_Bitstream[213];
assign ConfigBits[924] = Emulate_Bitstream[212];
assign ConfigBits[923] = Emulate_Bitstream[211];
assign ConfigBits[922] = Emulate_Bitstream[210];
assign ConfigBits[921] = Emulate_Bitstream[209];
assign ConfigBits[920] = Emulate_Bitstream[208];
assign ConfigBits[919] = Emulate_Bitstream[207];
assign ConfigBits[918] = Emulate_Bitstream[206];
assign ConfigBits[917] = Emulate_Bitstream[205];
assign ConfigBits[916] = Emulate_Bitstream[204];
assign ConfigBits[915] = Emulate_Bitstream[203];
assign ConfigBits[914] = Emulate_Bitstream[202];
assign ConfigBits[913] = Emulate_Bitstream[201];
assign ConfigBits[912] = Emulate_Bitstream[200];
assign ConfigBits[911] = Emulate_Bitstream[199];
assign ConfigBits[910] = Emulate_Bitstream[198];
assign ConfigBits[909] = Emulate_Bitstream[197];
assign ConfigBits[908] = Emulate_Bitstream[196];
assign ConfigBits[907] = Emulate_Bitstream[195];
assign ConfigBits[906] = Emulate_Bitstream[194];
assign ConfigBits[905] = Emulate_Bitstream[193];
assign ConfigBits[904] = Emulate_Bitstream[192];
assign ConfigBits[903] = Emulate_Bitstream[255];
assign ConfigBits[902] = Emulate_Bitstream[254];
assign ConfigBits[901] = Emulate_Bitstream[253];
assign ConfigBits[900] = Emulate_Bitstream[252];
assign ConfigBits[899] = Emulate_Bitstream[251];
assign ConfigBits[898] = Emulate_Bitstream[250];
assign ConfigBits[897] = Emulate_Bitstream[249];
assign ConfigBits[896] = Emulate_Bitstream[248];
assign ConfigBits[895] = Emulate_Bitstream[247];
assign ConfigBits[894] = Emulate_Bitstream[246];
assign ConfigBits[893] = Emulate_Bitstream[245];
assign ConfigBits[892] = Emulate_Bitstream[244];
assign ConfigBits[891] = Emulate_Bitstream[243];
assign ConfigBits[890] = Emulate_Bitstream[242];
assign ConfigBits[889] = Emulate_Bitstream[241];
assign ConfigBits[888] = Emulate_Bitstream[240];
assign ConfigBits[887] = Emulate_Bitstream[239];
assign ConfigBits[886] = Emulate_Bitstream[238];
assign ConfigBits[885] = Emulate_Bitstream[237];
assign ConfigBits[884] = Emulate_Bitstream[236];
assign ConfigBits[883] = Emulate_Bitstream[235];
assign ConfigBits[882] = Emulate_Bitstream[234];
assign ConfigBits[881] = Emulate_Bitstream[233];
assign ConfigBits[880] = Emulate_Bitstream[232];
assign ConfigBits[879] = Emulate_Bitstream[231];
assign ConfigBits[878] = Emulate_Bitstream[230];
assign ConfigBits[877] = Emulate_Bitstream[229];
assign ConfigBits[876] = Emulate_Bitstream[228];
assign ConfigBits[875] = Emulate_Bitstream[227];
assign ConfigBits[874] = Emulate_Bitstream[226];
assign ConfigBits[873] = Emulate_Bitstream[225];
assign ConfigBits[872] = Emulate_Bitstream[224];
assign ConfigBits[871] = Emulate_Bitstream[287];
assign ConfigBits[870] = Emulate_Bitstream[286];
assign ConfigBits[869] = Emulate_Bitstream[285];
assign ConfigBits[868] = Emulate_Bitstream[284];
assign ConfigBits[867] = Emulate_Bitstream[283];
assign ConfigBits[866] = Emulate_Bitstream[282];
assign ConfigBits[865] = Emulate_Bitstream[281];
assign ConfigBits[864] = Emulate_Bitstream[280];
assign ConfigBits[863] = Emulate_Bitstream[279];
assign ConfigBits[862] = Emulate_Bitstream[278];
assign ConfigBits[861] = Emulate_Bitstream[277];
assign ConfigBits[860] = Emulate_Bitstream[276];
assign ConfigBits[859] = Emulate_Bitstream[275];
assign ConfigBits[858] = Emulate_Bitstream[274];
assign ConfigBits[857] = Emulate_Bitstream[273];
assign ConfigBits[856] = Emulate_Bitstream[272];
assign ConfigBits[855] = Emulate_Bitstream[271];
assign ConfigBits[854] = Emulate_Bitstream[270];
assign ConfigBits[853] = Emulate_Bitstream[269];
assign ConfigBits[852] = Emulate_Bitstream[268];
assign ConfigBits[851] = Emulate_Bitstream[267];
assign ConfigBits[850] = Emulate_Bitstream[266];
assign ConfigBits[849] = Emulate_Bitstream[265];
assign ConfigBits[848] = Emulate_Bitstream[264];
assign ConfigBits[847] = Emulate_Bitstream[263];
assign ConfigBits[846] = Emulate_Bitstream[262];
assign ConfigBits[845] = Emulate_Bitstream[261];
assign ConfigBits[844] = Emulate_Bitstream[260];
assign ConfigBits[843] = Emulate_Bitstream[259];
assign ConfigBits[842] = Emulate_Bitstream[258];
assign ConfigBits[841] = Emulate_Bitstream[257];
assign ConfigBits[840] = Emulate_Bitstream[256];
assign ConfigBits[839] = Emulate_Bitstream[319];
assign ConfigBits[838] = Emulate_Bitstream[318];
assign ConfigBits[837] = Emulate_Bitstream[317];
assign ConfigBits[836] = Emulate_Bitstream[316];
assign ConfigBits[835] = Emulate_Bitstream[315];
assign ConfigBits[834] = Emulate_Bitstream[314];
assign ConfigBits[833] = Emulate_Bitstream[313];
assign ConfigBits[832] = Emulate_Bitstream[312];
assign ConfigBits[831] = Emulate_Bitstream[311];
assign ConfigBits[830] = Emulate_Bitstream[310];
assign ConfigBits[829] = Emulate_Bitstream[309];
assign ConfigBits[828] = Emulate_Bitstream[308];
assign ConfigBits[827] = Emulate_Bitstream[307];
assign ConfigBits[826] = Emulate_Bitstream[306];
assign ConfigBits[825] = Emulate_Bitstream[305];
assign ConfigBits[824] = Emulate_Bitstream[304];
assign ConfigBits[823] = Emulate_Bitstream[303];
assign ConfigBits[822] = Emulate_Bitstream[302];
assign ConfigBits[821] = Emulate_Bitstream[301];
assign ConfigBits[820] = Emulate_Bitstream[300];
assign ConfigBits[819] = Emulate_Bitstream[299];
assign ConfigBits[818] = Emulate_Bitstream[298];
assign ConfigBits[817] = Emulate_Bitstream[297];
assign ConfigBits[816] = Emulate_Bitstream[296];
assign ConfigBits[815] = Emulate_Bitstream[295];
assign ConfigBits[814] = Emulate_Bitstream[294];
assign ConfigBits[813] = Emulate_Bitstream[293];
assign ConfigBits[812] = Emulate_Bitstream[292];
assign ConfigBits[811] = Emulate_Bitstream[291];
assign ConfigBits[810] = Emulate_Bitstream[290];
assign ConfigBits[809] = Emulate_Bitstream[289];
assign ConfigBits[808] = Emulate_Bitstream[288];
assign ConfigBits[807] = Emulate_Bitstream[351];
assign ConfigBits[806] = Emulate_Bitstream[350];
assign ConfigBits[805] = Emulate_Bitstream[349];
assign ConfigBits[804] = Emulate_Bitstream[348];
assign ConfigBits[803] = Emulate_Bitstream[347];
assign ConfigBits[802] = Emulate_Bitstream[346];
assign ConfigBits[801] = Emulate_Bitstream[345];
assign ConfigBits[800] = Emulate_Bitstream[344];
assign ConfigBits[799] = Emulate_Bitstream[343];
assign ConfigBits[798] = Emulate_Bitstream[342];
assign ConfigBits[797] = Emulate_Bitstream[341];
assign ConfigBits[796] = Emulate_Bitstream[340];
assign ConfigBits[795] = Emulate_Bitstream[339];
assign ConfigBits[794] = Emulate_Bitstream[338];
assign ConfigBits[793] = Emulate_Bitstream[337];
assign ConfigBits[792] = Emulate_Bitstream[336];
assign ConfigBits[791] = Emulate_Bitstream[335];
assign ConfigBits[790] = Emulate_Bitstream[334];
assign ConfigBits[789] = Emulate_Bitstream[333];
assign ConfigBits[788] = Emulate_Bitstream[332];
assign ConfigBits[787] = Emulate_Bitstream[331];
assign ConfigBits[786] = Emulate_Bitstream[330];
assign ConfigBits[785] = Emulate_Bitstream[329];
assign ConfigBits[784] = Emulate_Bitstream[328];
assign ConfigBits[783] = Emulate_Bitstream[327];
assign ConfigBits[782] = Emulate_Bitstream[326];
assign ConfigBits[781] = Emulate_Bitstream[325];
assign ConfigBits[780] = Emulate_Bitstream[324];
assign ConfigBits[779] = Emulate_Bitstream[323];
assign ConfigBits[778] = Emulate_Bitstream[322];
assign ConfigBits[777] = Emulate_Bitstream[321];
assign ConfigBits[776] = Emulate_Bitstream[320];
assign ConfigBits[775] = Emulate_Bitstream[383];
assign ConfigBits[774] = Emulate_Bitstream[382];
assign ConfigBits[773] = Emulate_Bitstream[381];
assign ConfigBits[772] = Emulate_Bitstream[380];
assign ConfigBits[771] = Emulate_Bitstream[379];
assign ConfigBits[770] = Emulate_Bitstream[378];
assign ConfigBits[769] = Emulate_Bitstream[377];
assign ConfigBits[768] = Emulate_Bitstream[376];
assign ConfigBits[767] = Emulate_Bitstream[375];
assign ConfigBits[766] = Emulate_Bitstream[374];
assign ConfigBits[765] = Emulate_Bitstream[373];
assign ConfigBits[764] = Emulate_Bitstream[372];
assign ConfigBits[763] = Emulate_Bitstream[371];
assign ConfigBits[762] = Emulate_Bitstream[370];
assign ConfigBits[761] = Emulate_Bitstream[369];
assign ConfigBits[760] = Emulate_Bitstream[368];
assign ConfigBits[759] = Emulate_Bitstream[367];
assign ConfigBits[758] = Emulate_Bitstream[366];
assign ConfigBits[757] = Emulate_Bitstream[365];
assign ConfigBits[756] = Emulate_Bitstream[364];
assign ConfigBits[755] = Emulate_Bitstream[363];
assign ConfigBits[754] = Emulate_Bitstream[362];
assign ConfigBits[753] = Emulate_Bitstream[361];
assign ConfigBits[752] = Emulate_Bitstream[360];
assign ConfigBits[751] = Emulate_Bitstream[359];
assign ConfigBits[750] = Emulate_Bitstream[358];
assign ConfigBits[749] = Emulate_Bitstream[357];
assign ConfigBits[748] = Emulate_Bitstream[356];
assign ConfigBits[747] = Emulate_Bitstream[355];
assign ConfigBits[746] = Emulate_Bitstream[354];
assign ConfigBits[745] = Emulate_Bitstream[353];
assign ConfigBits[744] = Emulate_Bitstream[352];
assign ConfigBits[743] = Emulate_Bitstream[415];
assign ConfigBits[742] = Emulate_Bitstream[414];
assign ConfigBits[741] = Emulate_Bitstream[413];
assign ConfigBits[740] = Emulate_Bitstream[412];
assign ConfigBits[739] = Emulate_Bitstream[411];
assign ConfigBits[738] = Emulate_Bitstream[410];
assign ConfigBits[737] = Emulate_Bitstream[409];
assign ConfigBits[736] = Emulate_Bitstream[408];
assign ConfigBits[735] = Emulate_Bitstream[407];
assign ConfigBits[734] = Emulate_Bitstream[406];
assign ConfigBits[733] = Emulate_Bitstream[405];
assign ConfigBits[732] = Emulate_Bitstream[404];
assign ConfigBits[731] = Emulate_Bitstream[403];
assign ConfigBits[730] = Emulate_Bitstream[402];
assign ConfigBits[729] = Emulate_Bitstream[401];
assign ConfigBits[728] = Emulate_Bitstream[400];
assign ConfigBits[727] = Emulate_Bitstream[399];
assign ConfigBits[726] = Emulate_Bitstream[398];
assign ConfigBits[725] = Emulate_Bitstream[397];
assign ConfigBits[724] = Emulate_Bitstream[396];
assign ConfigBits[723] = Emulate_Bitstream[395];
assign ConfigBits[722] = Emulate_Bitstream[394];
assign ConfigBits[721] = Emulate_Bitstream[393];
assign ConfigBits[720] = Emulate_Bitstream[392];
assign ConfigBits[719] = Emulate_Bitstream[391];
assign ConfigBits[718] = Emulate_Bitstream[390];
assign ConfigBits[717] = Emulate_Bitstream[389];
assign ConfigBits[716] = Emulate_Bitstream[388];
assign ConfigBits[715] = Emulate_Bitstream[387];
assign ConfigBits[714] = Emulate_Bitstream[386];
assign ConfigBits[713] = Emulate_Bitstream[385];
assign ConfigBits[712] = Emulate_Bitstream[384];
assign ConfigBits[711] = Emulate_Bitstream[447];
assign ConfigBits[710] = Emulate_Bitstream[446];
assign ConfigBits[709] = Emulate_Bitstream[445];
assign ConfigBits[708] = Emulate_Bitstream[444];
assign ConfigBits[707] = Emulate_Bitstream[443];
assign ConfigBits[706] = Emulate_Bitstream[442];
assign ConfigBits[705] = Emulate_Bitstream[441];
assign ConfigBits[704] = Emulate_Bitstream[440];
assign ConfigBits[703] = Emulate_Bitstream[439];
assign ConfigBits[702] = Emulate_Bitstream[438];
assign ConfigBits[701] = Emulate_Bitstream[437];
assign ConfigBits[700] = Emulate_Bitstream[436];
assign ConfigBits[699] = Emulate_Bitstream[435];
assign ConfigBits[698] = Emulate_Bitstream[434];
assign ConfigBits[697] = Emulate_Bitstream[433];
assign ConfigBits[696] = Emulate_Bitstream[432];
assign ConfigBits[695] = Emulate_Bitstream[431];
assign ConfigBits[694] = Emulate_Bitstream[430];
assign ConfigBits[693] = Emulate_Bitstream[429];
assign ConfigBits[692] = Emulate_Bitstream[428];
assign ConfigBits[691] = Emulate_Bitstream[427];
assign ConfigBits[690] = Emulate_Bitstream[426];
assign ConfigBits[689] = Emulate_Bitstream[425];
assign ConfigBits[688] = Emulate_Bitstream[424];
assign ConfigBits[687] = Emulate_Bitstream[423];
assign ConfigBits[686] = Emulate_Bitstream[422];
assign ConfigBits[685] = Emulate_Bitstream[421];
assign ConfigBits[684] = Emulate_Bitstream[420];
assign ConfigBits[683] = Emulate_Bitstream[419];
assign ConfigBits[682] = Emulate_Bitstream[418];
assign ConfigBits[681] = Emulate_Bitstream[417];
assign ConfigBits[680] = Emulate_Bitstream[416];
assign ConfigBits[679] = Emulate_Bitstream[479];
assign ConfigBits[678] = Emulate_Bitstream[478];
assign ConfigBits[677] = Emulate_Bitstream[477];
assign ConfigBits[676] = Emulate_Bitstream[476];
assign ConfigBits[675] = Emulate_Bitstream[475];
assign ConfigBits[674] = Emulate_Bitstream[474];
assign ConfigBits[673] = Emulate_Bitstream[473];
assign ConfigBits[672] = Emulate_Bitstream[472];
assign ConfigBits[671] = Emulate_Bitstream[471];
assign ConfigBits[670] = Emulate_Bitstream[470];
assign ConfigBits[669] = Emulate_Bitstream[469];
assign ConfigBits[668] = Emulate_Bitstream[468];
assign ConfigBits[667] = Emulate_Bitstream[467];
assign ConfigBits[666] = Emulate_Bitstream[466];
assign ConfigBits[665] = Emulate_Bitstream[465];
assign ConfigBits[664] = Emulate_Bitstream[464];
assign ConfigBits[663] = Emulate_Bitstream[463];
assign ConfigBits[662] = Emulate_Bitstream[462];
assign ConfigBits[661] = Emulate_Bitstream[461];
assign ConfigBits[660] = Emulate_Bitstream[460];
assign ConfigBits[659] = Emulate_Bitstream[459];
assign ConfigBits[658] = Emulate_Bitstream[458];
assign ConfigBits[657] = Emulate_Bitstream[457];
assign ConfigBits[656] = Emulate_Bitstream[456];
assign ConfigBits[655] = Emulate_Bitstream[455];
assign ConfigBits[654] = Emulate_Bitstream[454];
assign ConfigBits[653] = Emulate_Bitstream[453];
assign ConfigBits[652] = Emulate_Bitstream[452];
assign ConfigBits[651] = Emulate_Bitstream[451];
assign ConfigBits[650] = Emulate_Bitstream[450];
assign ConfigBits[649] = Emulate_Bitstream[449];
assign ConfigBits[648] = Emulate_Bitstream[448];
assign ConfigBits[647] = Emulate_Bitstream[511];
assign ConfigBits[646] = Emulate_Bitstream[510];
assign ConfigBits[645] = Emulate_Bitstream[509];
assign ConfigBits[644] = Emulate_Bitstream[508];
assign ConfigBits[643] = Emulate_Bitstream[507];
assign ConfigBits[642] = Emulate_Bitstream[506];
assign ConfigBits[641] = Emulate_Bitstream[505];
assign ConfigBits[640] = Emulate_Bitstream[504];
assign ConfigBits[639] = Emulate_Bitstream[503];
assign ConfigBits[638] = Emulate_Bitstream[502];
assign ConfigBits[637] = Emulate_Bitstream[501];
assign ConfigBits[636] = Emulate_Bitstream[500];
assign ConfigBits[635] = Emulate_Bitstream[499];
assign ConfigBits[634] = Emulate_Bitstream[498];
assign ConfigBits[633] = Emulate_Bitstream[497];
assign ConfigBits[632] = Emulate_Bitstream[496];
assign ConfigBits[631] = Emulate_Bitstream[495];
assign ConfigBits[630] = Emulate_Bitstream[494];
assign ConfigBits[629] = Emulate_Bitstream[493];
assign ConfigBits[628] = Emulate_Bitstream[492];
assign ConfigBits[627] = Emulate_Bitstream[491];
assign ConfigBits[626] = Emulate_Bitstream[490];
assign ConfigBits[625] = Emulate_Bitstream[489];
assign ConfigBits[624] = Emulate_Bitstream[488];
assign ConfigBits[623] = Emulate_Bitstream[487];
assign ConfigBits[622] = Emulate_Bitstream[486];
assign ConfigBits[621] = Emulate_Bitstream[485];
assign ConfigBits[620] = Emulate_Bitstream[484];
assign ConfigBits[619] = Emulate_Bitstream[483];
assign ConfigBits[618] = Emulate_Bitstream[482];
assign ConfigBits[617] = Emulate_Bitstream[481];
assign ConfigBits[616] = Emulate_Bitstream[480];
assign ConfigBits[615] = Emulate_Bitstream[543];
assign ConfigBits[614] = Emulate_Bitstream[542];
assign ConfigBits[613] = Emulate_Bitstream[541];
assign ConfigBits[612] = Emulate_Bitstream[540];
assign ConfigBits[611] = Emulate_Bitstream[539];
assign ConfigBits[610] = Emulate_Bitstream[538];
assign ConfigBits[609] = Emulate_Bitstream[537];
assign ConfigBits[608] = Emulate_Bitstream[536];
assign ConfigBits[607] = Emulate_Bitstream[535];
assign ConfigBits[606] = Emulate_Bitstream[534];
assign ConfigBits[605] = Emulate_Bitstream[533];
assign ConfigBits[604] = Emulate_Bitstream[532];
assign ConfigBits[603] = Emulate_Bitstream[531];
assign ConfigBits[602] = Emulate_Bitstream[530];
assign ConfigBits[601] = Emulate_Bitstream[529];
assign ConfigBits[600] = Emulate_Bitstream[528];
assign ConfigBits[599] = Emulate_Bitstream[527];
assign ConfigBits[598] = Emulate_Bitstream[526];
assign ConfigBits[597] = Emulate_Bitstream[525];
assign ConfigBits[596] = Emulate_Bitstream[524];
assign ConfigBits[595] = Emulate_Bitstream[523];
assign ConfigBits[594] = Emulate_Bitstream[522];
assign ConfigBits[593] = Emulate_Bitstream[521];
assign ConfigBits[592] = Emulate_Bitstream[520];
assign ConfigBits[591] = Emulate_Bitstream[519];
assign ConfigBits[590] = Emulate_Bitstream[518];
assign ConfigBits[589] = Emulate_Bitstream[517];
assign ConfigBits[588] = Emulate_Bitstream[516];
assign ConfigBits[587] = Emulate_Bitstream[515];
assign ConfigBits[586] = Emulate_Bitstream[514];
assign ConfigBits[585] = Emulate_Bitstream[513];
assign ConfigBits[584] = Emulate_Bitstream[512];
assign ConfigBits[583] = Emulate_Bitstream[575];
assign ConfigBits[582] = Emulate_Bitstream[574];
assign ConfigBits[581] = Emulate_Bitstream[573];
assign ConfigBits[580] = Emulate_Bitstream[572];
assign ConfigBits[579] = Emulate_Bitstream[571];
assign ConfigBits[578] = Emulate_Bitstream[570];
assign ConfigBits[577] = Emulate_Bitstream[569];
assign ConfigBits[576] = Emulate_Bitstream[568];
assign ConfigBits[575] = Emulate_Bitstream[567];
assign ConfigBits[574] = Emulate_Bitstream[566];
assign ConfigBits[573] = Emulate_Bitstream[565];
assign ConfigBits[572] = Emulate_Bitstream[564];
assign ConfigBits[571] = Emulate_Bitstream[563];
assign ConfigBits[570] = Emulate_Bitstream[562];
assign ConfigBits[569] = Emulate_Bitstream[561];
assign ConfigBits[568] = Emulate_Bitstream[560];
assign ConfigBits[567] = Emulate_Bitstream[559];
assign ConfigBits[566] = Emulate_Bitstream[558];
assign ConfigBits[565] = Emulate_Bitstream[557];
assign ConfigBits[564] = Emulate_Bitstream[556];
assign ConfigBits[563] = Emulate_Bitstream[555];
assign ConfigBits[562] = Emulate_Bitstream[554];
assign ConfigBits[561] = Emulate_Bitstream[553];
assign ConfigBits[560] = Emulate_Bitstream[552];
assign ConfigBits[559] = Emulate_Bitstream[551];
assign ConfigBits[558] = Emulate_Bitstream[550];
assign ConfigBits[557] = Emulate_Bitstream[549];
assign ConfigBits[556] = Emulate_Bitstream[548];
assign ConfigBits[555] = Emulate_Bitstream[547];
assign ConfigBits[554] = Emulate_Bitstream[546];
assign ConfigBits[553] = Emulate_Bitstream[545];
assign ConfigBits[552] = Emulate_Bitstream[544];
assign ConfigBits[551] = Emulate_Bitstream[607];
assign ConfigBits[550] = Emulate_Bitstream[606];
assign ConfigBits[549] = Emulate_Bitstream[605];
assign ConfigBits[548] = Emulate_Bitstream[604];
assign ConfigBits[547] = Emulate_Bitstream[603];
assign ConfigBits[546] = Emulate_Bitstream[602];
assign ConfigBits[545] = Emulate_Bitstream[601];
assign ConfigBits[544] = Emulate_Bitstream[600];
assign ConfigBits[543] = Emulate_Bitstream[599];
assign ConfigBits[542] = Emulate_Bitstream[598];
assign ConfigBits[541] = Emulate_Bitstream[597];
assign ConfigBits[540] = Emulate_Bitstream[596];
assign ConfigBits[539] = Emulate_Bitstream[595];
assign ConfigBits[538] = Emulate_Bitstream[594];
assign ConfigBits[537] = Emulate_Bitstream[593];
assign ConfigBits[536] = Emulate_Bitstream[592];
assign ConfigBits[535] = Emulate_Bitstream[591];
assign ConfigBits[534] = Emulate_Bitstream[590];
assign ConfigBits[533] = Emulate_Bitstream[589];
assign ConfigBits[532] = Emulate_Bitstream[588];
assign ConfigBits[531] = Emulate_Bitstream[587];
assign ConfigBits[530] = Emulate_Bitstream[586];
assign ConfigBits[529] = Emulate_Bitstream[585];
assign ConfigBits[528] = Emulate_Bitstream[584];
assign ConfigBits[527] = Emulate_Bitstream[583];
assign ConfigBits[526] = Emulate_Bitstream[582];
assign ConfigBits[525] = Emulate_Bitstream[581];
assign ConfigBits[524] = Emulate_Bitstream[580];
assign ConfigBits[523] = Emulate_Bitstream[579];
assign ConfigBits[522] = Emulate_Bitstream[578];
assign ConfigBits[521] = Emulate_Bitstream[577];
assign ConfigBits[520] = Emulate_Bitstream[576];
assign ConfigBits[519] = Emulate_Bitstream[639];
assign ConfigBits[518] = Emulate_Bitstream[638];
assign ConfigBits[517] = Emulate_Bitstream[637];
assign ConfigBits[516] = Emulate_Bitstream[636];
assign ConfigBits[515] = Emulate_Bitstream[635];
assign ConfigBits[514] = Emulate_Bitstream[634];
assign ConfigBits[513] = Emulate_Bitstream[633];
assign ConfigBits[512] = Emulate_Bitstream[632];
assign ConfigBits[511] = Emulate_Bitstream[631];
assign ConfigBits[510] = Emulate_Bitstream[630];
assign ConfigBits[509] = Emulate_Bitstream[629];
assign ConfigBits[508] = Emulate_Bitstream[628];
assign ConfigBits[507] = Emulate_Bitstream[627];
assign ConfigBits[506] = Emulate_Bitstream[626];
assign ConfigBits[505] = Emulate_Bitstream[625];
assign ConfigBits[504] = Emulate_Bitstream[624];
assign ConfigBits[503] = Emulate_Bitstream[623];
assign ConfigBits[502] = Emulate_Bitstream[622];
assign ConfigBits[501] = Emulate_Bitstream[621];
assign ConfigBits[500] = Emulate_Bitstream[620];
assign ConfigBits[499] = Emulate_Bitstream[619];
assign ConfigBits[498] = Emulate_Bitstream[618];
assign ConfigBits[497] = Emulate_Bitstream[617];
assign ConfigBits[496] = Emulate_Bitstream[616];
assign ConfigBits[495] = Emulate_Bitstream[615];
assign ConfigBits[494] = Emulate_Bitstream[614];
assign ConfigBits[493] = Emulate_Bitstream[613];
assign ConfigBits[492] = Emulate_Bitstream[612];
assign ConfigBits[491] = Emulate_Bitstream[611];
assign ConfigBits[490] = Emulate_Bitstream[610];
assign ConfigBits[489] = Emulate_Bitstream[609];
assign ConfigBits[488] = Emulate_Bitstream[608];
assign ConfigBits[487] = Emulate_Bitstream[671];
assign ConfigBits[486] = Emulate_Bitstream[670];
assign ConfigBits[485] = Emulate_Bitstream[669];
assign ConfigBits[484] = Emulate_Bitstream[668];
assign ConfigBits[483] = Emulate_Bitstream[667];
assign ConfigBits[482] = Emulate_Bitstream[666];
assign ConfigBits[481] = Emulate_Bitstream[665];
assign ConfigBits[480] = Emulate_Bitstream[664];
assign ConfigBits[479] = Emulate_Bitstream[663];
assign ConfigBits[478] = Emulate_Bitstream[662];
assign ConfigBits[477] = Emulate_Bitstream[661];
assign ConfigBits[476] = Emulate_Bitstream[660];
assign ConfigBits[475] = Emulate_Bitstream[659];
assign ConfigBits[474] = Emulate_Bitstream[658];
assign ConfigBits[473] = Emulate_Bitstream[657];
assign ConfigBits[472] = Emulate_Bitstream[656];
assign ConfigBits[471] = Emulate_Bitstream[655];
assign ConfigBits[470] = Emulate_Bitstream[654];
assign ConfigBits[469] = Emulate_Bitstream[653];
assign ConfigBits[468] = Emulate_Bitstream[652];
assign ConfigBits[467] = Emulate_Bitstream[651];
assign ConfigBits[466] = Emulate_Bitstream[650];
assign ConfigBits[465] = Emulate_Bitstream[649];
assign ConfigBits[464] = Emulate_Bitstream[648];
assign ConfigBits[463] = Emulate_Bitstream[647];
assign ConfigBits[462] = Emulate_Bitstream[646];
assign ConfigBits[461] = Emulate_Bitstream[645];
assign ConfigBits[460] = Emulate_Bitstream[644];
assign ConfigBits[459] = Emulate_Bitstream[643];
assign ConfigBits[458] = Emulate_Bitstream[642];
assign ConfigBits[457] = Emulate_Bitstream[641];
assign ConfigBits[456] = Emulate_Bitstream[640];
assign ConfigBits[455] = Emulate_Bitstream[703];
assign ConfigBits[454] = Emulate_Bitstream[702];
assign ConfigBits[453] = Emulate_Bitstream[701];
assign ConfigBits[452] = Emulate_Bitstream[700];
assign ConfigBits[451] = Emulate_Bitstream[699];
assign ConfigBits[450] = Emulate_Bitstream[698];
assign ConfigBits[449] = Emulate_Bitstream[697];
assign ConfigBits[448] = Emulate_Bitstream[696];
assign ConfigBits[447] = Emulate_Bitstream[695];
assign ConfigBits[446] = Emulate_Bitstream[694];
assign ConfigBits[445] = Emulate_Bitstream[693];
assign ConfigBits[444] = Emulate_Bitstream[692];
assign ConfigBits[443] = Emulate_Bitstream[691];
assign ConfigBits[442] = Emulate_Bitstream[690];
assign ConfigBits[441] = Emulate_Bitstream[689];
assign ConfigBits[440] = Emulate_Bitstream[688];
assign ConfigBits[439] = Emulate_Bitstream[687];
assign ConfigBits[438] = Emulate_Bitstream[686];
assign ConfigBits[437] = Emulate_Bitstream[685];
assign ConfigBits[436] = Emulate_Bitstream[684];
assign ConfigBits[435] = Emulate_Bitstream[683];
assign ConfigBits[434] = Emulate_Bitstream[682];
assign ConfigBits[433] = Emulate_Bitstream[681];
assign ConfigBits[432] = Emulate_Bitstream[680];
assign ConfigBits[431] = Emulate_Bitstream[679];
assign ConfigBits[430] = Emulate_Bitstream[678];
assign ConfigBits[429] = Emulate_Bitstream[677];
assign ConfigBits[428] = Emulate_Bitstream[676];
assign ConfigBits[427] = Emulate_Bitstream[675];
assign ConfigBits[426] = Emulate_Bitstream[674];
assign ConfigBits[425] = Emulate_Bitstream[673];
assign ConfigBits[424] = Emulate_Bitstream[672];
assign ConfigBits[423] = Emulate_Bitstream[735];
assign ConfigBits[422] = Emulate_Bitstream[734];
assign ConfigBits[421] = Emulate_Bitstream[733];
assign ConfigBits[420] = Emulate_Bitstream[732];
assign ConfigBits[419] = Emulate_Bitstream[731];
assign ConfigBits[418] = Emulate_Bitstream[730];
assign ConfigBits[417] = Emulate_Bitstream[729];
assign ConfigBits[416] = Emulate_Bitstream[728];
assign ConfigBits[415] = Emulate_Bitstream[727];
assign ConfigBits[414] = Emulate_Bitstream[726];
assign ConfigBits[413] = Emulate_Bitstream[725];
assign ConfigBits[412] = Emulate_Bitstream[724];
assign ConfigBits[411] = Emulate_Bitstream[723];
assign ConfigBits[410] = Emulate_Bitstream[722];
assign ConfigBits[409] = Emulate_Bitstream[721];
assign ConfigBits[408] = Emulate_Bitstream[720];
assign ConfigBits[407] = Emulate_Bitstream[719];
assign ConfigBits[406] = Emulate_Bitstream[718];
assign ConfigBits[405] = Emulate_Bitstream[717];
assign ConfigBits[404] = Emulate_Bitstream[716];
assign ConfigBits[403] = Emulate_Bitstream[715];
assign ConfigBits[402] = Emulate_Bitstream[714];
assign ConfigBits[401] = Emulate_Bitstream[713];
assign ConfigBits[400] = Emulate_Bitstream[712];
assign ConfigBits[399] = Emulate_Bitstream[711];
assign ConfigBits[398] = Emulate_Bitstream[710];
assign ConfigBits[397] = Emulate_Bitstream[709];
assign ConfigBits[396] = Emulate_Bitstream[708];
assign ConfigBits[395] = Emulate_Bitstream[707];
assign ConfigBits[394] = Emulate_Bitstream[706];
assign ConfigBits[393] = Emulate_Bitstream[705];
assign ConfigBits[392] = Emulate_Bitstream[704];
assign ConfigBits[391] = Emulate_Bitstream[767];
assign ConfigBits[390] = Emulate_Bitstream[766];
assign ConfigBits[389] = Emulate_Bitstream[765];
assign ConfigBits[388] = Emulate_Bitstream[764];
assign ConfigBits[387] = Emulate_Bitstream[763];
assign ConfigBits[386] = Emulate_Bitstream[762];
assign ConfigBits[385] = Emulate_Bitstream[761];
assign ConfigBits[384] = Emulate_Bitstream[760];
assign ConfigBits[383] = Emulate_Bitstream[759];
assign ConfigBits[382] = Emulate_Bitstream[758];
assign ConfigBits[381] = Emulate_Bitstream[757];
assign ConfigBits[380] = Emulate_Bitstream[756];
assign ConfigBits[379] = Emulate_Bitstream[755];
assign ConfigBits[378] = Emulate_Bitstream[754];
assign ConfigBits[377] = Emulate_Bitstream[753];
assign ConfigBits[376] = Emulate_Bitstream[752];
assign ConfigBits[375] = Emulate_Bitstream[751];
assign ConfigBits[374] = Emulate_Bitstream[750];
assign ConfigBits[373] = Emulate_Bitstream[749];
assign ConfigBits[372] = Emulate_Bitstream[748];
assign ConfigBits[371] = Emulate_Bitstream[747];
assign ConfigBits[370] = Emulate_Bitstream[746];
assign ConfigBits[369] = Emulate_Bitstream[745];
assign ConfigBits[368] = Emulate_Bitstream[744];
assign ConfigBits[367] = Emulate_Bitstream[743];
assign ConfigBits[366] = Emulate_Bitstream[742];
assign ConfigBits[365] = Emulate_Bitstream[741];
assign ConfigBits[364] = Emulate_Bitstream[740];
assign ConfigBits[363] = Emulate_Bitstream[739];
assign ConfigBits[362] = Emulate_Bitstream[738];
assign ConfigBits[361] = Emulate_Bitstream[737];
assign ConfigBits[360] = Emulate_Bitstream[736];
assign ConfigBits[359] = Emulate_Bitstream[799];
assign ConfigBits[358] = Emulate_Bitstream[798];
assign ConfigBits[357] = Emulate_Bitstream[797];
assign ConfigBits[356] = Emulate_Bitstream[796];
assign ConfigBits[355] = Emulate_Bitstream[795];
assign ConfigBits[354] = Emulate_Bitstream[794];
assign ConfigBits[353] = Emulate_Bitstream[793];
assign ConfigBits[352] = Emulate_Bitstream[792];
assign ConfigBits[351] = Emulate_Bitstream[791];
assign ConfigBits[350] = Emulate_Bitstream[790];
assign ConfigBits[349] = Emulate_Bitstream[789];
assign ConfigBits[348] = Emulate_Bitstream[788];
assign ConfigBits[347] = Emulate_Bitstream[787];
assign ConfigBits[346] = Emulate_Bitstream[786];
assign ConfigBits[345] = Emulate_Bitstream[785];
assign ConfigBits[344] = Emulate_Bitstream[784];
assign ConfigBits[343] = Emulate_Bitstream[783];
assign ConfigBits[342] = Emulate_Bitstream[782];
assign ConfigBits[341] = Emulate_Bitstream[781];
assign ConfigBits[340] = Emulate_Bitstream[780];
assign ConfigBits[339] = Emulate_Bitstream[779];
assign ConfigBits[338] = Emulate_Bitstream[778];
assign ConfigBits[337] = Emulate_Bitstream[777];
assign ConfigBits[336] = Emulate_Bitstream[776];
assign ConfigBits[335] = Emulate_Bitstream[775];
assign ConfigBits[334] = Emulate_Bitstream[774];
assign ConfigBits[333] = Emulate_Bitstream[773];
assign ConfigBits[332] = Emulate_Bitstream[772];
assign ConfigBits[331] = Emulate_Bitstream[771];
assign ConfigBits[330] = Emulate_Bitstream[770];
assign ConfigBits[329] = Emulate_Bitstream[769];
assign ConfigBits[328] = Emulate_Bitstream[768];
assign ConfigBits[327] = Emulate_Bitstream[831];
assign ConfigBits[326] = Emulate_Bitstream[830];
assign ConfigBits[325] = Emulate_Bitstream[829];
assign ConfigBits[324] = Emulate_Bitstream[828];
assign ConfigBits[323] = Emulate_Bitstream[827];
assign ConfigBits[322] = Emulate_Bitstream[826];
assign ConfigBits[321] = Emulate_Bitstream[825];
assign ConfigBits[320] = Emulate_Bitstream[824];
assign ConfigBits[319] = Emulate_Bitstream[823];
assign ConfigBits[318] = Emulate_Bitstream[822];
assign ConfigBits[317] = Emulate_Bitstream[821];
assign ConfigBits[316] = Emulate_Bitstream[820];
assign ConfigBits[315] = Emulate_Bitstream[819];
assign ConfigBits[314] = Emulate_Bitstream[818];
assign ConfigBits[313] = Emulate_Bitstream[817];
assign ConfigBits[312] = Emulate_Bitstream[816];
assign ConfigBits[311] = Emulate_Bitstream[815];
assign ConfigBits[310] = Emulate_Bitstream[814];
assign ConfigBits[309] = Emulate_Bitstream[813];
assign ConfigBits[308] = Emulate_Bitstream[812];
assign ConfigBits[307] = Emulate_Bitstream[811];
assign ConfigBits[306] = Emulate_Bitstream[810];
assign ConfigBits[305] = Emulate_Bitstream[809];
assign ConfigBits[304] = Emulate_Bitstream[808];
assign ConfigBits[303] = Emulate_Bitstream[807];
assign ConfigBits[302] = Emulate_Bitstream[806];
assign ConfigBits[301] = Emulate_Bitstream[805];
assign ConfigBits[300] = Emulate_Bitstream[804];
assign ConfigBits[299] = Emulate_Bitstream[803];
assign ConfigBits[298] = Emulate_Bitstream[802];
assign ConfigBits[297] = Emulate_Bitstream[801];
assign ConfigBits[296] = Emulate_Bitstream[800];
assign ConfigBits[295] = Emulate_Bitstream[863];
assign ConfigBits[294] = Emulate_Bitstream[862];
assign ConfigBits[293] = Emulate_Bitstream[861];
assign ConfigBits[292] = Emulate_Bitstream[860];
assign ConfigBits[291] = Emulate_Bitstream[859];
assign ConfigBits[290] = Emulate_Bitstream[858];
assign ConfigBits[289] = Emulate_Bitstream[857];
assign ConfigBits[288] = Emulate_Bitstream[856];
assign ConfigBits[287] = Emulate_Bitstream[855];
assign ConfigBits[286] = Emulate_Bitstream[854];
assign ConfigBits[285] = Emulate_Bitstream[853];
assign ConfigBits[284] = Emulate_Bitstream[852];
assign ConfigBits[283] = Emulate_Bitstream[851];
assign ConfigBits[282] = Emulate_Bitstream[850];
assign ConfigBits[281] = Emulate_Bitstream[849];
assign ConfigBits[280] = Emulate_Bitstream[848];
assign ConfigBits[279] = Emulate_Bitstream[847];
assign ConfigBits[278] = Emulate_Bitstream[846];
assign ConfigBits[277] = Emulate_Bitstream[845];
assign ConfigBits[276] = Emulate_Bitstream[844];
assign ConfigBits[275] = Emulate_Bitstream[843];
assign ConfigBits[274] = Emulate_Bitstream[842];
assign ConfigBits[273] = Emulate_Bitstream[841];
assign ConfigBits[272] = Emulate_Bitstream[840];
assign ConfigBits[271] = Emulate_Bitstream[839];
assign ConfigBits[270] = Emulate_Bitstream[838];
assign ConfigBits[269] = Emulate_Bitstream[837];
assign ConfigBits[268] = Emulate_Bitstream[836];
assign ConfigBits[267] = Emulate_Bitstream[835];
assign ConfigBits[266] = Emulate_Bitstream[834];
assign ConfigBits[265] = Emulate_Bitstream[833];
assign ConfigBits[264] = Emulate_Bitstream[832];
assign ConfigBits[263] = Emulate_Bitstream[895];
assign ConfigBits[262] = Emulate_Bitstream[894];
assign ConfigBits[261] = Emulate_Bitstream[893];
assign ConfigBits[260] = Emulate_Bitstream[892];
assign ConfigBits[259] = Emulate_Bitstream[891];
assign ConfigBits[258] = Emulate_Bitstream[890];
assign ConfigBits[257] = Emulate_Bitstream[889];
assign ConfigBits[256] = Emulate_Bitstream[888];
assign ConfigBits[255] = Emulate_Bitstream[887];
assign ConfigBits[254] = Emulate_Bitstream[886];
assign ConfigBits[253] = Emulate_Bitstream[885];
assign ConfigBits[252] = Emulate_Bitstream[884];
assign ConfigBits[251] = Emulate_Bitstream[883];
assign ConfigBits[250] = Emulate_Bitstream[882];
assign ConfigBits[249] = Emulate_Bitstream[881];
assign ConfigBits[248] = Emulate_Bitstream[880];
assign ConfigBits[247] = Emulate_Bitstream[879];
assign ConfigBits[246] = Emulate_Bitstream[878];
assign ConfigBits[245] = Emulate_Bitstream[877];
assign ConfigBits[244] = Emulate_Bitstream[876];
assign ConfigBits[243] = Emulate_Bitstream[875];
assign ConfigBits[242] = Emulate_Bitstream[874];
assign ConfigBits[241] = Emulate_Bitstream[873];
assign ConfigBits[240] = Emulate_Bitstream[872];
assign ConfigBits[239] = Emulate_Bitstream[871];
assign ConfigBits[238] = Emulate_Bitstream[870];
assign ConfigBits[237] = Emulate_Bitstream[869];
assign ConfigBits[236] = Emulate_Bitstream[868];
assign ConfigBits[235] = Emulate_Bitstream[867];
assign ConfigBits[234] = Emulate_Bitstream[866];
assign ConfigBits[233] = Emulate_Bitstream[865];
assign ConfigBits[232] = Emulate_Bitstream[864];
assign ConfigBits[231] = Emulate_Bitstream[927];
assign ConfigBits[230] = Emulate_Bitstream[926];
assign ConfigBits[229] = Emulate_Bitstream[925];
assign ConfigBits[228] = Emulate_Bitstream[924];
assign ConfigBits[227] = Emulate_Bitstream[923];
assign ConfigBits[226] = Emulate_Bitstream[922];
assign ConfigBits[225] = Emulate_Bitstream[921];
assign ConfigBits[224] = Emulate_Bitstream[920];
assign ConfigBits[223] = Emulate_Bitstream[919];
assign ConfigBits[222] = Emulate_Bitstream[918];
assign ConfigBits[221] = Emulate_Bitstream[917];
assign ConfigBits[220] = Emulate_Bitstream[916];
assign ConfigBits[219] = Emulate_Bitstream[915];
assign ConfigBits[218] = Emulate_Bitstream[914];
assign ConfigBits[217] = Emulate_Bitstream[913];
assign ConfigBits[216] = Emulate_Bitstream[912];
assign ConfigBits[215] = Emulate_Bitstream[911];
assign ConfigBits[214] = Emulate_Bitstream[910];
assign ConfigBits[213] = Emulate_Bitstream[909];
assign ConfigBits[212] = Emulate_Bitstream[908];
assign ConfigBits[211] = Emulate_Bitstream[907];
assign ConfigBits[210] = Emulate_Bitstream[906];
assign ConfigBits[209] = Emulate_Bitstream[905];
assign ConfigBits[208] = Emulate_Bitstream[904];
assign ConfigBits[207] = Emulate_Bitstream[903];
assign ConfigBits[206] = Emulate_Bitstream[902];
assign ConfigBits[205] = Emulate_Bitstream[901];
assign ConfigBits[204] = Emulate_Bitstream[900];
assign ConfigBits[203] = Emulate_Bitstream[899];
assign ConfigBits[202] = Emulate_Bitstream[898];
assign ConfigBits[201] = Emulate_Bitstream[897];
assign ConfigBits[200] = Emulate_Bitstream[896];
assign ConfigBits[199] = Emulate_Bitstream[959];
assign ConfigBits[198] = Emulate_Bitstream[958];
assign ConfigBits[197] = Emulate_Bitstream[957];
assign ConfigBits[196] = Emulate_Bitstream[956];
assign ConfigBits[195] = Emulate_Bitstream[955];
assign ConfigBits[194] = Emulate_Bitstream[954];
assign ConfigBits[193] = Emulate_Bitstream[953];
assign ConfigBits[192] = Emulate_Bitstream[952];
assign ConfigBits[191] = Emulate_Bitstream[951];
assign ConfigBits[190] = Emulate_Bitstream[950];
assign ConfigBits[189] = Emulate_Bitstream[949];
assign ConfigBits[188] = Emulate_Bitstream[948];
assign ConfigBits[187] = Emulate_Bitstream[947];
assign ConfigBits[186] = Emulate_Bitstream[946];
assign ConfigBits[185] = Emulate_Bitstream[945];
assign ConfigBits[184] = Emulate_Bitstream[944];
assign ConfigBits[183] = Emulate_Bitstream[943];
assign ConfigBits[182] = Emulate_Bitstream[942];
assign ConfigBits[181] = Emulate_Bitstream[941];
assign ConfigBits[180] = Emulate_Bitstream[940];
assign ConfigBits[179] = Emulate_Bitstream[939];
assign ConfigBits[178] = Emulate_Bitstream[938];
assign ConfigBits[177] = Emulate_Bitstream[937];
assign ConfigBits[176] = Emulate_Bitstream[936];
assign ConfigBits[175] = Emulate_Bitstream[935];
assign ConfigBits[174] = Emulate_Bitstream[934];
assign ConfigBits[173] = Emulate_Bitstream[933];
assign ConfigBits[172] = Emulate_Bitstream[932];
assign ConfigBits[171] = Emulate_Bitstream[931];
assign ConfigBits[170] = Emulate_Bitstream[930];
assign ConfigBits[169] = Emulate_Bitstream[929];
assign ConfigBits[168] = Emulate_Bitstream[928];
assign ConfigBits[167] = Emulate_Bitstream[991];
assign ConfigBits[166] = Emulate_Bitstream[990];
assign ConfigBits[165] = Emulate_Bitstream[989];
assign ConfigBits[164] = Emulate_Bitstream[988];
assign ConfigBits[163] = Emulate_Bitstream[987];
assign ConfigBits[162] = Emulate_Bitstream[986];
assign ConfigBits[161] = Emulate_Bitstream[985];
assign ConfigBits[160] = Emulate_Bitstream[984];
assign ConfigBits[159] = Emulate_Bitstream[983];
assign ConfigBits[158] = Emulate_Bitstream[982];
assign ConfigBits[157] = Emulate_Bitstream[981];
assign ConfigBits[156] = Emulate_Bitstream[980];
assign ConfigBits[155] = Emulate_Bitstream[979];
assign ConfigBits[154] = Emulate_Bitstream[978];
assign ConfigBits[153] = Emulate_Bitstream[977];
assign ConfigBits[152] = Emulate_Bitstream[976];
assign ConfigBits[151] = Emulate_Bitstream[975];
assign ConfigBits[150] = Emulate_Bitstream[974];
assign ConfigBits[149] = Emulate_Bitstream[973];
assign ConfigBits[148] = Emulate_Bitstream[972];
assign ConfigBits[147] = Emulate_Bitstream[971];
assign ConfigBits[146] = Emulate_Bitstream[970];
assign ConfigBits[145] = Emulate_Bitstream[969];
assign ConfigBits[144] = Emulate_Bitstream[968];
assign ConfigBits[143] = Emulate_Bitstream[967];
assign ConfigBits[142] = Emulate_Bitstream[966];
assign ConfigBits[141] = Emulate_Bitstream[965];
assign ConfigBits[140] = Emulate_Bitstream[964];
assign ConfigBits[139] = Emulate_Bitstream[963];
assign ConfigBits[138] = Emulate_Bitstream[962];
assign ConfigBits[137] = Emulate_Bitstream[961];
assign ConfigBits[136] = Emulate_Bitstream[960];
assign ConfigBits[135] = Emulate_Bitstream[1023];
assign ConfigBits[134] = Emulate_Bitstream[1022];
assign ConfigBits[133] = Emulate_Bitstream[1021];
assign ConfigBits[132] = Emulate_Bitstream[1020];
assign ConfigBits[131] = Emulate_Bitstream[1019];
assign ConfigBits[130] = Emulate_Bitstream[1018];
assign ConfigBits[129] = Emulate_Bitstream[1017];
assign ConfigBits[128] = Emulate_Bitstream[1016];
assign ConfigBits[127] = Emulate_Bitstream[1015];
assign ConfigBits[126] = Emulate_Bitstream[1014];
assign ConfigBits[125] = Emulate_Bitstream[1013];
assign ConfigBits[124] = Emulate_Bitstream[1012];
assign ConfigBits[123] = Emulate_Bitstream[1011];
assign ConfigBits[122] = Emulate_Bitstream[1010];
assign ConfigBits[121] = Emulate_Bitstream[1009];
assign ConfigBits[120] = Emulate_Bitstream[1008];
assign ConfigBits[119] = Emulate_Bitstream[1007];
assign ConfigBits[118] = Emulate_Bitstream[1006];
assign ConfigBits[117] = Emulate_Bitstream[1005];
assign ConfigBits[116] = Emulate_Bitstream[1004];
assign ConfigBits[115] = Emulate_Bitstream[1003];
assign ConfigBits[114] = Emulate_Bitstream[1002];
assign ConfigBits[113] = Emulate_Bitstream[1001];
assign ConfigBits[112] = Emulate_Bitstream[1000];
assign ConfigBits[111] = Emulate_Bitstream[999];
assign ConfigBits[110] = Emulate_Bitstream[998];
assign ConfigBits[109] = Emulate_Bitstream[997];
assign ConfigBits[108] = Emulate_Bitstream[996];
assign ConfigBits[107] = Emulate_Bitstream[995];
assign ConfigBits[106] = Emulate_Bitstream[994];
assign ConfigBits[105] = Emulate_Bitstream[993];
assign ConfigBits[104] = Emulate_Bitstream[992];
assign ConfigBits[103] = Emulate_Bitstream[1055];
assign ConfigBits[102] = Emulate_Bitstream[1054];
assign ConfigBits[101] = Emulate_Bitstream[1053];
assign ConfigBits[100] = Emulate_Bitstream[1052];
assign ConfigBits[99] = Emulate_Bitstream[1051];
assign ConfigBits[98] = Emulate_Bitstream[1050];
assign ConfigBits[97] = Emulate_Bitstream[1049];
assign ConfigBits[96] = Emulate_Bitstream[1048];
assign ConfigBits[95] = Emulate_Bitstream[1047];
assign ConfigBits[94] = Emulate_Bitstream[1046];
assign ConfigBits[93] = Emulate_Bitstream[1045];
assign ConfigBits[92] = Emulate_Bitstream[1044];
assign ConfigBits[91] = Emulate_Bitstream[1043];
assign ConfigBits[90] = Emulate_Bitstream[1042];
assign ConfigBits[89] = Emulate_Bitstream[1041];
assign ConfigBits[88] = Emulate_Bitstream[1040];
assign ConfigBits[87] = Emulate_Bitstream[1039];
assign ConfigBits[86] = Emulate_Bitstream[1038];
assign ConfigBits[85] = Emulate_Bitstream[1037];
assign ConfigBits[84] = Emulate_Bitstream[1036];
assign ConfigBits[83] = Emulate_Bitstream[1035];
assign ConfigBits[82] = Emulate_Bitstream[1034];
assign ConfigBits[81] = Emulate_Bitstream[1033];
assign ConfigBits[80] = Emulate_Bitstream[1032];
assign ConfigBits[79] = Emulate_Bitstream[1031];
assign ConfigBits[78] = Emulate_Bitstream[1030];
assign ConfigBits[77] = Emulate_Bitstream[1029];
assign ConfigBits[76] = Emulate_Bitstream[1028];
assign ConfigBits[75] = Emulate_Bitstream[1027];
assign ConfigBits[74] = Emulate_Bitstream[1026];
assign ConfigBits[73] = Emulate_Bitstream[1025];
assign ConfigBits[72] = Emulate_Bitstream[1024];
assign ConfigBits[71] = Emulate_Bitstream[1087];
assign ConfigBits[70] = Emulate_Bitstream[1086];
assign ConfigBits[69] = Emulate_Bitstream[1085];
assign ConfigBits[68] = Emulate_Bitstream[1084];
assign ConfigBits[67] = Emulate_Bitstream[1083];
assign ConfigBits[66] = Emulate_Bitstream[1082];
assign ConfigBits[65] = Emulate_Bitstream[1081];
assign ConfigBits[64] = Emulate_Bitstream[1080];
assign ConfigBits[63] = Emulate_Bitstream[1079];
assign ConfigBits[62] = Emulate_Bitstream[1078];
assign ConfigBits[61] = Emulate_Bitstream[1077];
assign ConfigBits[60] = Emulate_Bitstream[1076];
assign ConfigBits[59] = Emulate_Bitstream[1075];
assign ConfigBits[58] = Emulate_Bitstream[1074];
assign ConfigBits[57] = Emulate_Bitstream[1073];
assign ConfigBits[56] = Emulate_Bitstream[1072];
assign ConfigBits[55] = Emulate_Bitstream[1071];
assign ConfigBits[54] = Emulate_Bitstream[1070];
assign ConfigBits[53] = Emulate_Bitstream[1069];
assign ConfigBits[52] = Emulate_Bitstream[1068];
assign ConfigBits[51] = Emulate_Bitstream[1067];
assign ConfigBits[50] = Emulate_Bitstream[1066];
assign ConfigBits[49] = Emulate_Bitstream[1065];
assign ConfigBits[48] = Emulate_Bitstream[1064];
assign ConfigBits[47] = Emulate_Bitstream[1063];
assign ConfigBits[46] = Emulate_Bitstream[1062];
assign ConfigBits[45] = Emulate_Bitstream[1061];
assign ConfigBits[44] = Emulate_Bitstream[1060];
assign ConfigBits[43] = Emulate_Bitstream[1059];
assign ConfigBits[42] = Emulate_Bitstream[1058];
assign ConfigBits[41] = Emulate_Bitstream[1057];
assign ConfigBits[40] = Emulate_Bitstream[1056];
assign ConfigBits[39] = Emulate_Bitstream[1119];
assign ConfigBits[38] = Emulate_Bitstream[1118];
assign ConfigBits[37] = Emulate_Bitstream[1117];
assign ConfigBits[36] = Emulate_Bitstream[1116];
assign ConfigBits[35] = Emulate_Bitstream[1115];
assign ConfigBits[34] = Emulate_Bitstream[1114];
assign ConfigBits[33] = Emulate_Bitstream[1113];
assign ConfigBits[32] = Emulate_Bitstream[1112];
assign ConfigBits[31] = Emulate_Bitstream[1111];
assign ConfigBits[30] = Emulate_Bitstream[1110];
assign ConfigBits[29] = Emulate_Bitstream[1109];
assign ConfigBits[28] = Emulate_Bitstream[1108];
assign ConfigBits[27] = Emulate_Bitstream[1107];
assign ConfigBits[26] = Emulate_Bitstream[1106];
assign ConfigBits[25] = Emulate_Bitstream[1105];
assign ConfigBits[24] = Emulate_Bitstream[1104];
assign ConfigBits[23] = Emulate_Bitstream[1103];
assign ConfigBits[22] = Emulate_Bitstream[1102];
assign ConfigBits[21] = Emulate_Bitstream[1101];
assign ConfigBits[20] = Emulate_Bitstream[1100];
assign ConfigBits[19] = Emulate_Bitstream[1099];
assign ConfigBits[18] = Emulate_Bitstream[1098];
assign ConfigBits[17] = Emulate_Bitstream[1097];
assign ConfigBits[16] = Emulate_Bitstream[1096];
assign ConfigBits[15] = Emulate_Bitstream[1095];
assign ConfigBits[14] = Emulate_Bitstream[1094];
assign ConfigBits[13] = Emulate_Bitstream[1093];
assign ConfigBits[12] = Emulate_Bitstream[1092];
assign ConfigBits[11] = Emulate_Bitstream[1091];
assign ConfigBits[10] = Emulate_Bitstream[1090];
assign ConfigBits[9] = Emulate_Bitstream[1089];
assign ConfigBits[8] = Emulate_Bitstream[1088];
assign ConfigBits[7] = Emulate_Bitstream[1151];
assign ConfigBits[6] = Emulate_Bitstream[1150];
assign ConfigBits[5] = Emulate_Bitstream[1149];
assign ConfigBits[4] = Emulate_Bitstream[1148];
assign ConfigBits[3] = Emulate_Bitstream[1147];
assign ConfigBits[2] = Emulate_Bitstream[1146];
assign ConfigBits[1] = Emulate_Bitstream[1145];
assign ConfigBits[0] = Emulate_Bitstream[1144];
`else


assign DecodedFrameStrobe_11 = FrameStrobe[11] & FrameStrobe[12];
assign DecodedFrameStrobe_12 = FrameStrobe[11] & FrameStrobe[13];
assign DecodedFrameStrobe_13 = FrameStrobe[11] & FrameStrobe[14];
assign DecodedFrameStrobe_14 = FrameStrobe[11] & FrameStrobe[15];
assign DecodedFrameStrobe_15 = FrameStrobe[11] & FrameStrobe[16];
assign DecodedFrameStrobe_16 = FrameStrobe[11] & FrameStrobe[17];
assign DecodedFrameStrobe_17 = FrameStrobe[11] & FrameStrobe[18];
assign DecodedFrameStrobe_18 = FrameStrobe[11] & FrameStrobe[19];
assign DecodedFrameStrobe_19 = FrameStrobe[12] & FrameStrobe[13];
assign DecodedFrameStrobe_20 = FrameStrobe[12] & FrameStrobe[14];
assign DecodedFrameStrobe_21 = FrameStrobe[12] & FrameStrobe[15];
assign DecodedFrameStrobe_22 = FrameStrobe[12] & FrameStrobe[16];
assign DecodedFrameStrobe_23 = FrameStrobe[12] & FrameStrobe[17];
assign DecodedFrameStrobe_24 = FrameStrobe[12] & FrameStrobe[18];
assign DecodedFrameStrobe_25 = FrameStrobe[12] & FrameStrobe[19];
assign DecodedFrameStrobe_26 = FrameStrobe[13] & FrameStrobe[14];
assign DecodedFrameStrobe_27 = FrameStrobe[13] & FrameStrobe[15];
assign DecodedFrameStrobe_28 = FrameStrobe[13] & FrameStrobe[16];
assign DecodedFrameStrobe_29 = FrameStrobe[13] & FrameStrobe[17];
assign DecodedFrameStrobe_30 = FrameStrobe[13] & FrameStrobe[18];
assign DecodedFrameStrobe_31 = FrameStrobe[13] & FrameStrobe[19];
assign DecodedFrameStrobe_32 = FrameStrobe[14] & FrameStrobe[15];
assign DecodedFrameStrobe_33 = FrameStrobe[14] & FrameStrobe[16];
assign DecodedFrameStrobe_34 = FrameStrobe[14] & FrameStrobe[17];
assign DecodedFrameStrobe_35 = FrameStrobe[14] & FrameStrobe[18]; //instantiate frame latches
config_latch Inst_frame0_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1127]),
    .QN(ConfigBits_N[1127])
);

config_latch Inst_frame0_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1126]),
    .QN(ConfigBits_N[1126])
);

config_latch Inst_frame0_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1125]),
    .QN(ConfigBits_N[1125])
);

config_latch Inst_frame0_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1124]),
    .QN(ConfigBits_N[1124])
);

config_latch Inst_frame0_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1123]),
    .QN(ConfigBits_N[1123])
);

config_latch Inst_frame0_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1122]),
    .QN(ConfigBits_N[1122])
);

config_latch Inst_frame0_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1121]),
    .QN(ConfigBits_N[1121])
);

config_latch Inst_frame0_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1120]),
    .QN(ConfigBits_N[1120])
);

config_latch Inst_frame0_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1119]),
    .QN(ConfigBits_N[1119])
);

config_latch Inst_frame0_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1118]),
    .QN(ConfigBits_N[1118])
);

config_latch Inst_frame0_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1117]),
    .QN(ConfigBits_N[1117])
);

config_latch Inst_frame0_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1116]),
    .QN(ConfigBits_N[1116])
);

config_latch Inst_frame0_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1115]),
    .QN(ConfigBits_N[1115])
);

config_latch Inst_frame0_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1114]),
    .QN(ConfigBits_N[1114])
);

config_latch Inst_frame0_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1113]),
    .QN(ConfigBits_N[1113])
);

config_latch Inst_frame0_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1112]),
    .QN(ConfigBits_N[1112])
);

config_latch Inst_frame0_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1111]),
    .QN(ConfigBits_N[1111])
);

config_latch Inst_frame0_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1110]),
    .QN(ConfigBits_N[1110])
);

config_latch Inst_frame0_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1109]),
    .QN(ConfigBits_N[1109])
);

config_latch Inst_frame0_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1108]),
    .QN(ConfigBits_N[1108])
);

config_latch Inst_frame0_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1107]),
    .QN(ConfigBits_N[1107])
);

config_latch Inst_frame0_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1106]),
    .QN(ConfigBits_N[1106])
);

config_latch Inst_frame0_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1105]),
    .QN(ConfigBits_N[1105])
);

config_latch Inst_frame0_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1104]),
    .QN(ConfigBits_N[1104])
);

config_latch Inst_frame0_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1103]),
    .QN(ConfigBits_N[1103])
);

config_latch Inst_frame0_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1102]),
    .QN(ConfigBits_N[1102])
);

config_latch Inst_frame0_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1101]),
    .QN(ConfigBits_N[1101])
);

config_latch Inst_frame0_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1100]),
    .QN(ConfigBits_N[1100])
);

config_latch Inst_frame0_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1099]),
    .QN(ConfigBits_N[1099])
);

config_latch Inst_frame0_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1098]),
    .QN(ConfigBits_N[1098])
);

config_latch Inst_frame0_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1097]),
    .QN(ConfigBits_N[1097])
);

config_latch Inst_frame0_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[0]),
    .Q(ConfigBits[1096]),
    .QN(ConfigBits_N[1096])
);

config_latch Inst_frame1_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1095]),
    .QN(ConfigBits_N[1095])
);

config_latch Inst_frame1_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1094]),
    .QN(ConfigBits_N[1094])
);

config_latch Inst_frame1_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1093]),
    .QN(ConfigBits_N[1093])
);

config_latch Inst_frame1_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1092]),
    .QN(ConfigBits_N[1092])
);

config_latch Inst_frame1_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1091]),
    .QN(ConfigBits_N[1091])
);

config_latch Inst_frame1_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1090]),
    .QN(ConfigBits_N[1090])
);

config_latch Inst_frame1_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1089]),
    .QN(ConfigBits_N[1089])
);

config_latch Inst_frame1_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1088]),
    .QN(ConfigBits_N[1088])
);

config_latch Inst_frame1_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1087]),
    .QN(ConfigBits_N[1087])
);

config_latch Inst_frame1_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1086]),
    .QN(ConfigBits_N[1086])
);

config_latch Inst_frame1_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1085]),
    .QN(ConfigBits_N[1085])
);

config_latch Inst_frame1_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1084]),
    .QN(ConfigBits_N[1084])
);

config_latch Inst_frame1_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1083]),
    .QN(ConfigBits_N[1083])
);

config_latch Inst_frame1_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1082]),
    .QN(ConfigBits_N[1082])
);

config_latch Inst_frame1_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1081]),
    .QN(ConfigBits_N[1081])
);

config_latch Inst_frame1_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1080]),
    .QN(ConfigBits_N[1080])
);

config_latch Inst_frame1_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1079]),
    .QN(ConfigBits_N[1079])
);

config_latch Inst_frame1_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1078]),
    .QN(ConfigBits_N[1078])
);

config_latch Inst_frame1_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1077]),
    .QN(ConfigBits_N[1077])
);

config_latch Inst_frame1_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1076]),
    .QN(ConfigBits_N[1076])
);

config_latch Inst_frame1_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1075]),
    .QN(ConfigBits_N[1075])
);

config_latch Inst_frame1_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1074]),
    .QN(ConfigBits_N[1074])
);

config_latch Inst_frame1_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1073]),
    .QN(ConfigBits_N[1073])
);

config_latch Inst_frame1_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1072]),
    .QN(ConfigBits_N[1072])
);

config_latch Inst_frame1_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1071]),
    .QN(ConfigBits_N[1071])
);

config_latch Inst_frame1_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1070]),
    .QN(ConfigBits_N[1070])
);

config_latch Inst_frame1_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1069]),
    .QN(ConfigBits_N[1069])
);

config_latch Inst_frame1_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1068]),
    .QN(ConfigBits_N[1068])
);

config_latch Inst_frame1_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1067]),
    .QN(ConfigBits_N[1067])
);

config_latch Inst_frame1_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1066]),
    .QN(ConfigBits_N[1066])
);

config_latch Inst_frame1_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1065]),
    .QN(ConfigBits_N[1065])
);

config_latch Inst_frame1_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[1]),
    .Q(ConfigBits[1064]),
    .QN(ConfigBits_N[1064])
);

config_latch Inst_frame2_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1063]),
    .QN(ConfigBits_N[1063])
);

config_latch Inst_frame2_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1062]),
    .QN(ConfigBits_N[1062])
);

config_latch Inst_frame2_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1061]),
    .QN(ConfigBits_N[1061])
);

config_latch Inst_frame2_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1060]),
    .QN(ConfigBits_N[1060])
);

config_latch Inst_frame2_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1059]),
    .QN(ConfigBits_N[1059])
);

config_latch Inst_frame2_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1058]),
    .QN(ConfigBits_N[1058])
);

config_latch Inst_frame2_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1057]),
    .QN(ConfigBits_N[1057])
);

config_latch Inst_frame2_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1056]),
    .QN(ConfigBits_N[1056])
);

config_latch Inst_frame2_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1055]),
    .QN(ConfigBits_N[1055])
);

config_latch Inst_frame2_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1054]),
    .QN(ConfigBits_N[1054])
);

config_latch Inst_frame2_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1053]),
    .QN(ConfigBits_N[1053])
);

config_latch Inst_frame2_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1052]),
    .QN(ConfigBits_N[1052])
);

config_latch Inst_frame2_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1051]),
    .QN(ConfigBits_N[1051])
);

config_latch Inst_frame2_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1050]),
    .QN(ConfigBits_N[1050])
);

config_latch Inst_frame2_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1049]),
    .QN(ConfigBits_N[1049])
);

config_latch Inst_frame2_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1048]),
    .QN(ConfigBits_N[1048])
);

config_latch Inst_frame2_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1047]),
    .QN(ConfigBits_N[1047])
);

config_latch Inst_frame2_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1046]),
    .QN(ConfigBits_N[1046])
);

config_latch Inst_frame2_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1045]),
    .QN(ConfigBits_N[1045])
);

config_latch Inst_frame2_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1044]),
    .QN(ConfigBits_N[1044])
);

config_latch Inst_frame2_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1043]),
    .QN(ConfigBits_N[1043])
);

config_latch Inst_frame2_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1042]),
    .QN(ConfigBits_N[1042])
);

config_latch Inst_frame2_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1041]),
    .QN(ConfigBits_N[1041])
);

config_latch Inst_frame2_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1040]),
    .QN(ConfigBits_N[1040])
);

config_latch Inst_frame2_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1039]),
    .QN(ConfigBits_N[1039])
);

config_latch Inst_frame2_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1038]),
    .QN(ConfigBits_N[1038])
);

config_latch Inst_frame2_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1037]),
    .QN(ConfigBits_N[1037])
);

config_latch Inst_frame2_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1036]),
    .QN(ConfigBits_N[1036])
);

config_latch Inst_frame2_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1035]),
    .QN(ConfigBits_N[1035])
);

config_latch Inst_frame2_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1034]),
    .QN(ConfigBits_N[1034])
);

config_latch Inst_frame2_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1033]),
    .QN(ConfigBits_N[1033])
);

config_latch Inst_frame2_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[2]),
    .Q(ConfigBits[1032]),
    .QN(ConfigBits_N[1032])
);

config_latch Inst_frame3_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1031]),
    .QN(ConfigBits_N[1031])
);

config_latch Inst_frame3_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1030]),
    .QN(ConfigBits_N[1030])
);

config_latch Inst_frame3_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1029]),
    .QN(ConfigBits_N[1029])
);

config_latch Inst_frame3_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1028]),
    .QN(ConfigBits_N[1028])
);

config_latch Inst_frame3_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1027]),
    .QN(ConfigBits_N[1027])
);

config_latch Inst_frame3_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1026]),
    .QN(ConfigBits_N[1026])
);

config_latch Inst_frame3_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1025]),
    .QN(ConfigBits_N[1025])
);

config_latch Inst_frame3_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1024]),
    .QN(ConfigBits_N[1024])
);

config_latch Inst_frame3_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1023]),
    .QN(ConfigBits_N[1023])
);

config_latch Inst_frame3_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1022]),
    .QN(ConfigBits_N[1022])
);

config_latch Inst_frame3_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1021]),
    .QN(ConfigBits_N[1021])
);

config_latch Inst_frame3_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1020]),
    .QN(ConfigBits_N[1020])
);

config_latch Inst_frame3_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1019]),
    .QN(ConfigBits_N[1019])
);

config_latch Inst_frame3_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1018]),
    .QN(ConfigBits_N[1018])
);

config_latch Inst_frame3_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1017]),
    .QN(ConfigBits_N[1017])
);

config_latch Inst_frame3_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1016]),
    .QN(ConfigBits_N[1016])
);

config_latch Inst_frame3_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1015]),
    .QN(ConfigBits_N[1015])
);

config_latch Inst_frame3_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1014]),
    .QN(ConfigBits_N[1014])
);

config_latch Inst_frame3_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1013]),
    .QN(ConfigBits_N[1013])
);

config_latch Inst_frame3_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1012]),
    .QN(ConfigBits_N[1012])
);

config_latch Inst_frame3_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1011]),
    .QN(ConfigBits_N[1011])
);

config_latch Inst_frame3_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1010]),
    .QN(ConfigBits_N[1010])
);

config_latch Inst_frame3_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1009]),
    .QN(ConfigBits_N[1009])
);

config_latch Inst_frame3_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1008]),
    .QN(ConfigBits_N[1008])
);

config_latch Inst_frame3_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1007]),
    .QN(ConfigBits_N[1007])
);

config_latch Inst_frame3_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1006]),
    .QN(ConfigBits_N[1006])
);

config_latch Inst_frame3_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1005]),
    .QN(ConfigBits_N[1005])
);

config_latch Inst_frame3_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1004]),
    .QN(ConfigBits_N[1004])
);

config_latch Inst_frame3_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1003]),
    .QN(ConfigBits_N[1003])
);

config_latch Inst_frame3_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1002]),
    .QN(ConfigBits_N[1002])
);

config_latch Inst_frame3_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1001]),
    .QN(ConfigBits_N[1001])
);

config_latch Inst_frame3_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[3]),
    .Q(ConfigBits[1000]),
    .QN(ConfigBits_N[1000])
);

config_latch Inst_frame4_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[999]),
    .QN(ConfigBits_N[999])
);

config_latch Inst_frame4_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[998]),
    .QN(ConfigBits_N[998])
);

config_latch Inst_frame4_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[997]),
    .QN(ConfigBits_N[997])
);

config_latch Inst_frame4_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[996]),
    .QN(ConfigBits_N[996])
);

config_latch Inst_frame4_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[995]),
    .QN(ConfigBits_N[995])
);

config_latch Inst_frame4_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[994]),
    .QN(ConfigBits_N[994])
);

config_latch Inst_frame4_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[993]),
    .QN(ConfigBits_N[993])
);

config_latch Inst_frame4_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[992]),
    .QN(ConfigBits_N[992])
);

config_latch Inst_frame4_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[991]),
    .QN(ConfigBits_N[991])
);

config_latch Inst_frame4_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[990]),
    .QN(ConfigBits_N[990])
);

config_latch Inst_frame4_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[989]),
    .QN(ConfigBits_N[989])
);

config_latch Inst_frame4_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[988]),
    .QN(ConfigBits_N[988])
);

config_latch Inst_frame4_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[987]),
    .QN(ConfigBits_N[987])
);

config_latch Inst_frame4_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[986]),
    .QN(ConfigBits_N[986])
);

config_latch Inst_frame4_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[985]),
    .QN(ConfigBits_N[985])
);

config_latch Inst_frame4_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[984]),
    .QN(ConfigBits_N[984])
);

config_latch Inst_frame4_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[983]),
    .QN(ConfigBits_N[983])
);

config_latch Inst_frame4_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[982]),
    .QN(ConfigBits_N[982])
);

config_latch Inst_frame4_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[981]),
    .QN(ConfigBits_N[981])
);

config_latch Inst_frame4_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[980]),
    .QN(ConfigBits_N[980])
);

config_latch Inst_frame4_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[979]),
    .QN(ConfigBits_N[979])
);

config_latch Inst_frame4_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[978]),
    .QN(ConfigBits_N[978])
);

config_latch Inst_frame4_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[977]),
    .QN(ConfigBits_N[977])
);

config_latch Inst_frame4_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[976]),
    .QN(ConfigBits_N[976])
);

config_latch Inst_frame4_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[975]),
    .QN(ConfigBits_N[975])
);

config_latch Inst_frame4_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[974]),
    .QN(ConfigBits_N[974])
);

config_latch Inst_frame4_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[973]),
    .QN(ConfigBits_N[973])
);

config_latch Inst_frame4_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[972]),
    .QN(ConfigBits_N[972])
);

config_latch Inst_frame4_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[971]),
    .QN(ConfigBits_N[971])
);

config_latch Inst_frame4_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[970]),
    .QN(ConfigBits_N[970])
);

config_latch Inst_frame4_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[969]),
    .QN(ConfigBits_N[969])
);

config_latch Inst_frame4_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[4]),
    .Q(ConfigBits[968]),
    .QN(ConfigBits_N[968])
);

config_latch Inst_frame5_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[967]),
    .QN(ConfigBits_N[967])
);

config_latch Inst_frame5_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[966]),
    .QN(ConfigBits_N[966])
);

config_latch Inst_frame5_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[965]),
    .QN(ConfigBits_N[965])
);

config_latch Inst_frame5_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[964]),
    .QN(ConfigBits_N[964])
);

config_latch Inst_frame5_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[963]),
    .QN(ConfigBits_N[963])
);

config_latch Inst_frame5_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[962]),
    .QN(ConfigBits_N[962])
);

config_latch Inst_frame5_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[961]),
    .QN(ConfigBits_N[961])
);

config_latch Inst_frame5_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[960]),
    .QN(ConfigBits_N[960])
);

config_latch Inst_frame5_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[959]),
    .QN(ConfigBits_N[959])
);

config_latch Inst_frame5_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[958]),
    .QN(ConfigBits_N[958])
);

config_latch Inst_frame5_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[957]),
    .QN(ConfigBits_N[957])
);

config_latch Inst_frame5_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[956]),
    .QN(ConfigBits_N[956])
);

config_latch Inst_frame5_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[955]),
    .QN(ConfigBits_N[955])
);

config_latch Inst_frame5_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[954]),
    .QN(ConfigBits_N[954])
);

config_latch Inst_frame5_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[953]),
    .QN(ConfigBits_N[953])
);

config_latch Inst_frame5_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[952]),
    .QN(ConfigBits_N[952])
);

config_latch Inst_frame5_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[951]),
    .QN(ConfigBits_N[951])
);

config_latch Inst_frame5_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[950]),
    .QN(ConfigBits_N[950])
);

config_latch Inst_frame5_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[949]),
    .QN(ConfigBits_N[949])
);

config_latch Inst_frame5_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[948]),
    .QN(ConfigBits_N[948])
);

config_latch Inst_frame5_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[947]),
    .QN(ConfigBits_N[947])
);

config_latch Inst_frame5_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[946]),
    .QN(ConfigBits_N[946])
);

config_latch Inst_frame5_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[945]),
    .QN(ConfigBits_N[945])
);

config_latch Inst_frame5_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[944]),
    .QN(ConfigBits_N[944])
);

config_latch Inst_frame5_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[943]),
    .QN(ConfigBits_N[943])
);

config_latch Inst_frame5_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[942]),
    .QN(ConfigBits_N[942])
);

config_latch Inst_frame5_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[941]),
    .QN(ConfigBits_N[941])
);

config_latch Inst_frame5_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[940]),
    .QN(ConfigBits_N[940])
);

config_latch Inst_frame5_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[939]),
    .QN(ConfigBits_N[939])
);

config_latch Inst_frame5_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[938]),
    .QN(ConfigBits_N[938])
);

config_latch Inst_frame5_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[937]),
    .QN(ConfigBits_N[937])
);

config_latch Inst_frame5_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[5]),
    .Q(ConfigBits[936]),
    .QN(ConfigBits_N[936])
);

config_latch Inst_frame6_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[935]),
    .QN(ConfigBits_N[935])
);

config_latch Inst_frame6_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[934]),
    .QN(ConfigBits_N[934])
);

config_latch Inst_frame6_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[933]),
    .QN(ConfigBits_N[933])
);

config_latch Inst_frame6_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[932]),
    .QN(ConfigBits_N[932])
);

config_latch Inst_frame6_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[931]),
    .QN(ConfigBits_N[931])
);

config_latch Inst_frame6_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[930]),
    .QN(ConfigBits_N[930])
);

config_latch Inst_frame6_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[929]),
    .QN(ConfigBits_N[929])
);

config_latch Inst_frame6_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[928]),
    .QN(ConfigBits_N[928])
);

config_latch Inst_frame6_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[927]),
    .QN(ConfigBits_N[927])
);

config_latch Inst_frame6_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[926]),
    .QN(ConfigBits_N[926])
);

config_latch Inst_frame6_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[925]),
    .QN(ConfigBits_N[925])
);

config_latch Inst_frame6_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[924]),
    .QN(ConfigBits_N[924])
);

config_latch Inst_frame6_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[923]),
    .QN(ConfigBits_N[923])
);

config_latch Inst_frame6_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[922]),
    .QN(ConfigBits_N[922])
);

config_latch Inst_frame6_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[921]),
    .QN(ConfigBits_N[921])
);

config_latch Inst_frame6_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[920]),
    .QN(ConfigBits_N[920])
);

config_latch Inst_frame6_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[919]),
    .QN(ConfigBits_N[919])
);

config_latch Inst_frame6_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[918]),
    .QN(ConfigBits_N[918])
);

config_latch Inst_frame6_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[917]),
    .QN(ConfigBits_N[917])
);

config_latch Inst_frame6_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[916]),
    .QN(ConfigBits_N[916])
);

config_latch Inst_frame6_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[915]),
    .QN(ConfigBits_N[915])
);

config_latch Inst_frame6_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[914]),
    .QN(ConfigBits_N[914])
);

config_latch Inst_frame6_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[913]),
    .QN(ConfigBits_N[913])
);

config_latch Inst_frame6_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[912]),
    .QN(ConfigBits_N[912])
);

config_latch Inst_frame6_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[911]),
    .QN(ConfigBits_N[911])
);

config_latch Inst_frame6_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[910]),
    .QN(ConfigBits_N[910])
);

config_latch Inst_frame6_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[909]),
    .QN(ConfigBits_N[909])
);

config_latch Inst_frame6_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[908]),
    .QN(ConfigBits_N[908])
);

config_latch Inst_frame6_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[907]),
    .QN(ConfigBits_N[907])
);

config_latch Inst_frame6_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[906]),
    .QN(ConfigBits_N[906])
);

config_latch Inst_frame6_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[905]),
    .QN(ConfigBits_N[905])
);

config_latch Inst_frame6_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[6]),
    .Q(ConfigBits[904]),
    .QN(ConfigBits_N[904])
);

config_latch Inst_frame7_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[903]),
    .QN(ConfigBits_N[903])
);

config_latch Inst_frame7_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[902]),
    .QN(ConfigBits_N[902])
);

config_latch Inst_frame7_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[901]),
    .QN(ConfigBits_N[901])
);

config_latch Inst_frame7_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[900]),
    .QN(ConfigBits_N[900])
);

config_latch Inst_frame7_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[899]),
    .QN(ConfigBits_N[899])
);

config_latch Inst_frame7_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[898]),
    .QN(ConfigBits_N[898])
);

config_latch Inst_frame7_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[897]),
    .QN(ConfigBits_N[897])
);

config_latch Inst_frame7_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[896]),
    .QN(ConfigBits_N[896])
);

config_latch Inst_frame7_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[895]),
    .QN(ConfigBits_N[895])
);

config_latch Inst_frame7_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[894]),
    .QN(ConfigBits_N[894])
);

config_latch Inst_frame7_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[893]),
    .QN(ConfigBits_N[893])
);

config_latch Inst_frame7_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[892]),
    .QN(ConfigBits_N[892])
);

config_latch Inst_frame7_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[891]),
    .QN(ConfigBits_N[891])
);

config_latch Inst_frame7_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[890]),
    .QN(ConfigBits_N[890])
);

config_latch Inst_frame7_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[889]),
    .QN(ConfigBits_N[889])
);

config_latch Inst_frame7_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[888]),
    .QN(ConfigBits_N[888])
);

config_latch Inst_frame7_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[887]),
    .QN(ConfigBits_N[887])
);

config_latch Inst_frame7_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[886]),
    .QN(ConfigBits_N[886])
);

config_latch Inst_frame7_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[885]),
    .QN(ConfigBits_N[885])
);

config_latch Inst_frame7_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[884]),
    .QN(ConfigBits_N[884])
);

config_latch Inst_frame7_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[883]),
    .QN(ConfigBits_N[883])
);

config_latch Inst_frame7_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[882]),
    .QN(ConfigBits_N[882])
);

config_latch Inst_frame7_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[881]),
    .QN(ConfigBits_N[881])
);

config_latch Inst_frame7_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[880]),
    .QN(ConfigBits_N[880])
);

config_latch Inst_frame7_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[879]),
    .QN(ConfigBits_N[879])
);

config_latch Inst_frame7_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[878]),
    .QN(ConfigBits_N[878])
);

config_latch Inst_frame7_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[877]),
    .QN(ConfigBits_N[877])
);

config_latch Inst_frame7_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[876]),
    .QN(ConfigBits_N[876])
);

config_latch Inst_frame7_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[875]),
    .QN(ConfigBits_N[875])
);

config_latch Inst_frame7_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[874]),
    .QN(ConfigBits_N[874])
);

config_latch Inst_frame7_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[873]),
    .QN(ConfigBits_N[873])
);

config_latch Inst_frame7_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[7]),
    .Q(ConfigBits[872]),
    .QN(ConfigBits_N[872])
);

config_latch Inst_frame8_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[871]),
    .QN(ConfigBits_N[871])
);

config_latch Inst_frame8_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[870]),
    .QN(ConfigBits_N[870])
);

config_latch Inst_frame8_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[869]),
    .QN(ConfigBits_N[869])
);

config_latch Inst_frame8_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[868]),
    .QN(ConfigBits_N[868])
);

config_latch Inst_frame8_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[867]),
    .QN(ConfigBits_N[867])
);

config_latch Inst_frame8_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[866]),
    .QN(ConfigBits_N[866])
);

config_latch Inst_frame8_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[865]),
    .QN(ConfigBits_N[865])
);

config_latch Inst_frame8_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[864]),
    .QN(ConfigBits_N[864])
);

config_latch Inst_frame8_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[863]),
    .QN(ConfigBits_N[863])
);

config_latch Inst_frame8_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[862]),
    .QN(ConfigBits_N[862])
);

config_latch Inst_frame8_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[861]),
    .QN(ConfigBits_N[861])
);

config_latch Inst_frame8_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[860]),
    .QN(ConfigBits_N[860])
);

config_latch Inst_frame8_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[859]),
    .QN(ConfigBits_N[859])
);

config_latch Inst_frame8_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[858]),
    .QN(ConfigBits_N[858])
);

config_latch Inst_frame8_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[857]),
    .QN(ConfigBits_N[857])
);

config_latch Inst_frame8_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[856]),
    .QN(ConfigBits_N[856])
);

config_latch Inst_frame8_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[855]),
    .QN(ConfigBits_N[855])
);

config_latch Inst_frame8_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[854]),
    .QN(ConfigBits_N[854])
);

config_latch Inst_frame8_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[853]),
    .QN(ConfigBits_N[853])
);

config_latch Inst_frame8_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[852]),
    .QN(ConfigBits_N[852])
);

config_latch Inst_frame8_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[851]),
    .QN(ConfigBits_N[851])
);

config_latch Inst_frame8_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[850]),
    .QN(ConfigBits_N[850])
);

config_latch Inst_frame8_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[849]),
    .QN(ConfigBits_N[849])
);

config_latch Inst_frame8_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[848]),
    .QN(ConfigBits_N[848])
);

config_latch Inst_frame8_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[847]),
    .QN(ConfigBits_N[847])
);

config_latch Inst_frame8_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[846]),
    .QN(ConfigBits_N[846])
);

config_latch Inst_frame8_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[845]),
    .QN(ConfigBits_N[845])
);

config_latch Inst_frame8_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[844]),
    .QN(ConfigBits_N[844])
);

config_latch Inst_frame8_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[843]),
    .QN(ConfigBits_N[843])
);

config_latch Inst_frame8_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[842]),
    .QN(ConfigBits_N[842])
);

config_latch Inst_frame8_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[841]),
    .QN(ConfigBits_N[841])
);

config_latch Inst_frame8_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[8]),
    .Q(ConfigBits[840]),
    .QN(ConfigBits_N[840])
);

config_latch Inst_frame9_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[839]),
    .QN(ConfigBits_N[839])
);

config_latch Inst_frame9_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[838]),
    .QN(ConfigBits_N[838])
);

config_latch Inst_frame9_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[837]),
    .QN(ConfigBits_N[837])
);

config_latch Inst_frame9_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[836]),
    .QN(ConfigBits_N[836])
);

config_latch Inst_frame9_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[835]),
    .QN(ConfigBits_N[835])
);

config_latch Inst_frame9_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[834]),
    .QN(ConfigBits_N[834])
);

config_latch Inst_frame9_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[833]),
    .QN(ConfigBits_N[833])
);

config_latch Inst_frame9_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[832]),
    .QN(ConfigBits_N[832])
);

config_latch Inst_frame9_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[831]),
    .QN(ConfigBits_N[831])
);

config_latch Inst_frame9_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[830]),
    .QN(ConfigBits_N[830])
);

config_latch Inst_frame9_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[829]),
    .QN(ConfigBits_N[829])
);

config_latch Inst_frame9_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[828]),
    .QN(ConfigBits_N[828])
);

config_latch Inst_frame9_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[827]),
    .QN(ConfigBits_N[827])
);

config_latch Inst_frame9_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[826]),
    .QN(ConfigBits_N[826])
);

config_latch Inst_frame9_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[825]),
    .QN(ConfigBits_N[825])
);

config_latch Inst_frame9_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[824]),
    .QN(ConfigBits_N[824])
);

config_latch Inst_frame9_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[823]),
    .QN(ConfigBits_N[823])
);

config_latch Inst_frame9_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[822]),
    .QN(ConfigBits_N[822])
);

config_latch Inst_frame9_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[821]),
    .QN(ConfigBits_N[821])
);

config_latch Inst_frame9_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[820]),
    .QN(ConfigBits_N[820])
);

config_latch Inst_frame9_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[819]),
    .QN(ConfigBits_N[819])
);

config_latch Inst_frame9_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[818]),
    .QN(ConfigBits_N[818])
);

config_latch Inst_frame9_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[817]),
    .QN(ConfigBits_N[817])
);

config_latch Inst_frame9_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[816]),
    .QN(ConfigBits_N[816])
);

config_latch Inst_frame9_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[815]),
    .QN(ConfigBits_N[815])
);

config_latch Inst_frame9_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[814]),
    .QN(ConfigBits_N[814])
);

config_latch Inst_frame9_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[813]),
    .QN(ConfigBits_N[813])
);

config_latch Inst_frame9_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[812]),
    .QN(ConfigBits_N[812])
);

config_latch Inst_frame9_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[811]),
    .QN(ConfigBits_N[811])
);

config_latch Inst_frame9_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[810]),
    .QN(ConfigBits_N[810])
);

config_latch Inst_frame9_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[809]),
    .QN(ConfigBits_N[809])
);

config_latch Inst_frame9_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[9]),
    .Q(ConfigBits[808]),
    .QN(ConfigBits_N[808])
);

config_latch Inst_frame10_bit31 (
    .D(FrameData[31]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[807]),
    .QN(ConfigBits_N[807])
);

config_latch Inst_frame10_bit30 (
    .D(FrameData[30]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[806]),
    .QN(ConfigBits_N[806])
);

config_latch Inst_frame10_bit29 (
    .D(FrameData[29]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[805]),
    .QN(ConfigBits_N[805])
);

config_latch Inst_frame10_bit28 (
    .D(FrameData[28]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[804]),
    .QN(ConfigBits_N[804])
);

config_latch Inst_frame10_bit27 (
    .D(FrameData[27]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[803]),
    .QN(ConfigBits_N[803])
);

config_latch Inst_frame10_bit26 (
    .D(FrameData[26]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[802]),
    .QN(ConfigBits_N[802])
);

config_latch Inst_frame10_bit25 (
    .D(FrameData[25]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[801]),
    .QN(ConfigBits_N[801])
);

config_latch Inst_frame10_bit24 (
    .D(FrameData[24]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[800]),
    .QN(ConfigBits_N[800])
);

config_latch Inst_frame10_bit23 (
    .D(FrameData[23]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[799]),
    .QN(ConfigBits_N[799])
);

config_latch Inst_frame10_bit22 (
    .D(FrameData[22]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[798]),
    .QN(ConfigBits_N[798])
);

config_latch Inst_frame10_bit21 (
    .D(FrameData[21]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[797]),
    .QN(ConfigBits_N[797])
);

config_latch Inst_frame10_bit20 (
    .D(FrameData[20]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[796]),
    .QN(ConfigBits_N[796])
);

config_latch Inst_frame10_bit19 (
    .D(FrameData[19]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[795]),
    .QN(ConfigBits_N[795])
);

config_latch Inst_frame10_bit18 (
    .D(FrameData[18]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[794]),
    .QN(ConfigBits_N[794])
);

config_latch Inst_frame10_bit17 (
    .D(FrameData[17]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[793]),
    .QN(ConfigBits_N[793])
);

config_latch Inst_frame10_bit16 (
    .D(FrameData[16]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[792]),
    .QN(ConfigBits_N[792])
);

config_latch Inst_frame10_bit15 (
    .D(FrameData[15]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[791]),
    .QN(ConfigBits_N[791])
);

config_latch Inst_frame10_bit14 (
    .D(FrameData[14]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[790]),
    .QN(ConfigBits_N[790])
);

config_latch Inst_frame10_bit13 (
    .D(FrameData[13]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[789]),
    .QN(ConfigBits_N[789])
);

config_latch Inst_frame10_bit12 (
    .D(FrameData[12]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[788]),
    .QN(ConfigBits_N[788])
);

config_latch Inst_frame10_bit11 (
    .D(FrameData[11]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[787]),
    .QN(ConfigBits_N[787])
);

config_latch Inst_frame10_bit10 (
    .D(FrameData[10]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[786]),
    .QN(ConfigBits_N[786])
);

config_latch Inst_frame10_bit9 (
    .D(FrameData[9]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[785]),
    .QN(ConfigBits_N[785])
);

config_latch Inst_frame10_bit8 (
    .D(FrameData[8]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[784]),
    .QN(ConfigBits_N[784])
);

config_latch Inst_frame10_bit7 (
    .D(FrameData[7]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[783]),
    .QN(ConfigBits_N[783])
);

config_latch Inst_frame10_bit6 (
    .D(FrameData[6]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[782]),
    .QN(ConfigBits_N[782])
);

config_latch Inst_frame10_bit5 (
    .D(FrameData[5]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[781]),
    .QN(ConfigBits_N[781])
);

config_latch Inst_frame10_bit4 (
    .D(FrameData[4]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[780]),
    .QN(ConfigBits_N[780])
);

config_latch Inst_frame10_bit3 (
    .D(FrameData[3]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[779]),
    .QN(ConfigBits_N[779])
);

config_latch Inst_frame10_bit2 (
    .D(FrameData[2]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[778]),
    .QN(ConfigBits_N[778])
);

config_latch Inst_frame10_bit1 (
    .D(FrameData[1]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[777]),
    .QN(ConfigBits_N[777])
);

config_latch Inst_frame10_bit0 (
    .D(FrameData[0]),
    .E(FrameStrobe[10]),
    .Q(ConfigBits[776]),
    .QN(ConfigBits_N[776])
);

config_latch Inst_frame11_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[775]),
    .QN(ConfigBits_N[775])
);

config_latch Inst_frame11_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[774]),
    .QN(ConfigBits_N[774])
);

config_latch Inst_frame11_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[773]),
    .QN(ConfigBits_N[773])
);

config_latch Inst_frame11_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[772]),
    .QN(ConfigBits_N[772])
);

config_latch Inst_frame11_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[771]),
    .QN(ConfigBits_N[771])
);

config_latch Inst_frame11_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[770]),
    .QN(ConfigBits_N[770])
);

config_latch Inst_frame11_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[769]),
    .QN(ConfigBits_N[769])
);

config_latch Inst_frame11_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[768]),
    .QN(ConfigBits_N[768])
);

config_latch Inst_frame11_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[767]),
    .QN(ConfigBits_N[767])
);

config_latch Inst_frame11_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[766]),
    .QN(ConfigBits_N[766])
);

config_latch Inst_frame11_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[765]),
    .QN(ConfigBits_N[765])
);

config_latch Inst_frame11_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[764]),
    .QN(ConfigBits_N[764])
);

config_latch Inst_frame11_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[763]),
    .QN(ConfigBits_N[763])
);

config_latch Inst_frame11_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[762]),
    .QN(ConfigBits_N[762])
);

config_latch Inst_frame11_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[761]),
    .QN(ConfigBits_N[761])
);

config_latch Inst_frame11_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[760]),
    .QN(ConfigBits_N[760])
);

config_latch Inst_frame11_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[759]),
    .QN(ConfigBits_N[759])
);

config_latch Inst_frame11_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[758]),
    .QN(ConfigBits_N[758])
);

config_latch Inst_frame11_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[757]),
    .QN(ConfigBits_N[757])
);

config_latch Inst_frame11_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[756]),
    .QN(ConfigBits_N[756])
);

config_latch Inst_frame11_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[755]),
    .QN(ConfigBits_N[755])
);

config_latch Inst_frame11_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[754]),
    .QN(ConfigBits_N[754])
);

config_latch Inst_frame11_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[753]),
    .QN(ConfigBits_N[753])
);

config_latch Inst_frame11_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[752]),
    .QN(ConfigBits_N[752])
);

config_latch Inst_frame11_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[751]),
    .QN(ConfigBits_N[751])
);

config_latch Inst_frame11_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[750]),
    .QN(ConfigBits_N[750])
);

config_latch Inst_frame11_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[749]),
    .QN(ConfigBits_N[749])
);

config_latch Inst_frame11_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[748]),
    .QN(ConfigBits_N[748])
);

config_latch Inst_frame11_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[747]),
    .QN(ConfigBits_N[747])
);

config_latch Inst_frame11_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[746]),
    .QN(ConfigBits_N[746])
);

config_latch Inst_frame11_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[745]),
    .QN(ConfigBits_N[745])
);

config_latch Inst_frame11_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_11),
    .Q(ConfigBits[744]),
    .QN(ConfigBits_N[744])
);

config_latch Inst_frame12_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[743]),
    .QN(ConfigBits_N[743])
);

config_latch Inst_frame12_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[742]),
    .QN(ConfigBits_N[742])
);

config_latch Inst_frame12_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[741]),
    .QN(ConfigBits_N[741])
);

config_latch Inst_frame12_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[740]),
    .QN(ConfigBits_N[740])
);

config_latch Inst_frame12_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[739]),
    .QN(ConfigBits_N[739])
);

config_latch Inst_frame12_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[738]),
    .QN(ConfigBits_N[738])
);

config_latch Inst_frame12_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[737]),
    .QN(ConfigBits_N[737])
);

config_latch Inst_frame12_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[736]),
    .QN(ConfigBits_N[736])
);

config_latch Inst_frame12_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[735]),
    .QN(ConfigBits_N[735])
);

config_latch Inst_frame12_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[734]),
    .QN(ConfigBits_N[734])
);

config_latch Inst_frame12_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[733]),
    .QN(ConfigBits_N[733])
);

config_latch Inst_frame12_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[732]),
    .QN(ConfigBits_N[732])
);

config_latch Inst_frame12_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[731]),
    .QN(ConfigBits_N[731])
);

config_latch Inst_frame12_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[730]),
    .QN(ConfigBits_N[730])
);

config_latch Inst_frame12_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[729]),
    .QN(ConfigBits_N[729])
);

config_latch Inst_frame12_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[728]),
    .QN(ConfigBits_N[728])
);

config_latch Inst_frame12_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[727]),
    .QN(ConfigBits_N[727])
);

config_latch Inst_frame12_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[726]),
    .QN(ConfigBits_N[726])
);

config_latch Inst_frame12_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[725]),
    .QN(ConfigBits_N[725])
);

config_latch Inst_frame12_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[724]),
    .QN(ConfigBits_N[724])
);

config_latch Inst_frame12_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[723]),
    .QN(ConfigBits_N[723])
);

config_latch Inst_frame12_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[722]),
    .QN(ConfigBits_N[722])
);

config_latch Inst_frame12_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[721]),
    .QN(ConfigBits_N[721])
);

config_latch Inst_frame12_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[720]),
    .QN(ConfigBits_N[720])
);

config_latch Inst_frame12_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[719]),
    .QN(ConfigBits_N[719])
);

config_latch Inst_frame12_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[718]),
    .QN(ConfigBits_N[718])
);

config_latch Inst_frame12_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[717]),
    .QN(ConfigBits_N[717])
);

config_latch Inst_frame12_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[716]),
    .QN(ConfigBits_N[716])
);

config_latch Inst_frame12_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[715]),
    .QN(ConfigBits_N[715])
);

config_latch Inst_frame12_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[714]),
    .QN(ConfigBits_N[714])
);

config_latch Inst_frame12_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[713]),
    .QN(ConfigBits_N[713])
);

config_latch Inst_frame12_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_12),
    .Q(ConfigBits[712]),
    .QN(ConfigBits_N[712])
);

config_latch Inst_frame13_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[711]),
    .QN(ConfigBits_N[711])
);

config_latch Inst_frame13_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[710]),
    .QN(ConfigBits_N[710])
);

config_latch Inst_frame13_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[709]),
    .QN(ConfigBits_N[709])
);

config_latch Inst_frame13_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[708]),
    .QN(ConfigBits_N[708])
);

config_latch Inst_frame13_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[707]),
    .QN(ConfigBits_N[707])
);

config_latch Inst_frame13_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[706]),
    .QN(ConfigBits_N[706])
);

config_latch Inst_frame13_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[705]),
    .QN(ConfigBits_N[705])
);

config_latch Inst_frame13_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[704]),
    .QN(ConfigBits_N[704])
);

config_latch Inst_frame13_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[703]),
    .QN(ConfigBits_N[703])
);

config_latch Inst_frame13_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[702]),
    .QN(ConfigBits_N[702])
);

config_latch Inst_frame13_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[701]),
    .QN(ConfigBits_N[701])
);

config_latch Inst_frame13_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[700]),
    .QN(ConfigBits_N[700])
);

config_latch Inst_frame13_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[699]),
    .QN(ConfigBits_N[699])
);

config_latch Inst_frame13_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[698]),
    .QN(ConfigBits_N[698])
);

config_latch Inst_frame13_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[697]),
    .QN(ConfigBits_N[697])
);

config_latch Inst_frame13_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[696]),
    .QN(ConfigBits_N[696])
);

config_latch Inst_frame13_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[695]),
    .QN(ConfigBits_N[695])
);

config_latch Inst_frame13_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[694]),
    .QN(ConfigBits_N[694])
);

config_latch Inst_frame13_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[693]),
    .QN(ConfigBits_N[693])
);

config_latch Inst_frame13_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[692]),
    .QN(ConfigBits_N[692])
);

config_latch Inst_frame13_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[691]),
    .QN(ConfigBits_N[691])
);

config_latch Inst_frame13_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[690]),
    .QN(ConfigBits_N[690])
);

config_latch Inst_frame13_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[689]),
    .QN(ConfigBits_N[689])
);

config_latch Inst_frame13_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[688]),
    .QN(ConfigBits_N[688])
);

config_latch Inst_frame13_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[687]),
    .QN(ConfigBits_N[687])
);

config_latch Inst_frame13_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[686]),
    .QN(ConfigBits_N[686])
);

config_latch Inst_frame13_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[685]),
    .QN(ConfigBits_N[685])
);

config_latch Inst_frame13_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[684]),
    .QN(ConfigBits_N[684])
);

config_latch Inst_frame13_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[683]),
    .QN(ConfigBits_N[683])
);

config_latch Inst_frame13_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[682]),
    .QN(ConfigBits_N[682])
);

config_latch Inst_frame13_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[681]),
    .QN(ConfigBits_N[681])
);

config_latch Inst_frame13_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_13),
    .Q(ConfigBits[680]),
    .QN(ConfigBits_N[680])
);

config_latch Inst_frame14_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[679]),
    .QN(ConfigBits_N[679])
);

config_latch Inst_frame14_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[678]),
    .QN(ConfigBits_N[678])
);

config_latch Inst_frame14_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[677]),
    .QN(ConfigBits_N[677])
);

config_latch Inst_frame14_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[676]),
    .QN(ConfigBits_N[676])
);

config_latch Inst_frame14_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[675]),
    .QN(ConfigBits_N[675])
);

config_latch Inst_frame14_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[674]),
    .QN(ConfigBits_N[674])
);

config_latch Inst_frame14_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[673]),
    .QN(ConfigBits_N[673])
);

config_latch Inst_frame14_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[672]),
    .QN(ConfigBits_N[672])
);

config_latch Inst_frame14_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[671]),
    .QN(ConfigBits_N[671])
);

config_latch Inst_frame14_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[670]),
    .QN(ConfigBits_N[670])
);

config_latch Inst_frame14_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[669]),
    .QN(ConfigBits_N[669])
);

config_latch Inst_frame14_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[668]),
    .QN(ConfigBits_N[668])
);

config_latch Inst_frame14_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[667]),
    .QN(ConfigBits_N[667])
);

config_latch Inst_frame14_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[666]),
    .QN(ConfigBits_N[666])
);

config_latch Inst_frame14_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[665]),
    .QN(ConfigBits_N[665])
);

config_latch Inst_frame14_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[664]),
    .QN(ConfigBits_N[664])
);

config_latch Inst_frame14_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[663]),
    .QN(ConfigBits_N[663])
);

config_latch Inst_frame14_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[662]),
    .QN(ConfigBits_N[662])
);

config_latch Inst_frame14_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[661]),
    .QN(ConfigBits_N[661])
);

config_latch Inst_frame14_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[660]),
    .QN(ConfigBits_N[660])
);

config_latch Inst_frame14_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[659]),
    .QN(ConfigBits_N[659])
);

config_latch Inst_frame14_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[658]),
    .QN(ConfigBits_N[658])
);

config_latch Inst_frame14_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[657]),
    .QN(ConfigBits_N[657])
);

config_latch Inst_frame14_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[656]),
    .QN(ConfigBits_N[656])
);

config_latch Inst_frame14_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[655]),
    .QN(ConfigBits_N[655])
);

config_latch Inst_frame14_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[654]),
    .QN(ConfigBits_N[654])
);

config_latch Inst_frame14_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[653]),
    .QN(ConfigBits_N[653])
);

config_latch Inst_frame14_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[652]),
    .QN(ConfigBits_N[652])
);

config_latch Inst_frame14_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[651]),
    .QN(ConfigBits_N[651])
);

config_latch Inst_frame14_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[650]),
    .QN(ConfigBits_N[650])
);

config_latch Inst_frame14_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[649]),
    .QN(ConfigBits_N[649])
);

config_latch Inst_frame14_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_14),
    .Q(ConfigBits[648]),
    .QN(ConfigBits_N[648])
);

config_latch Inst_frame15_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[647]),
    .QN(ConfigBits_N[647])
);

config_latch Inst_frame15_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[646]),
    .QN(ConfigBits_N[646])
);

config_latch Inst_frame15_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[645]),
    .QN(ConfigBits_N[645])
);

config_latch Inst_frame15_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[644]),
    .QN(ConfigBits_N[644])
);

config_latch Inst_frame15_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[643]),
    .QN(ConfigBits_N[643])
);

config_latch Inst_frame15_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[642]),
    .QN(ConfigBits_N[642])
);

config_latch Inst_frame15_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[641]),
    .QN(ConfigBits_N[641])
);

config_latch Inst_frame15_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[640]),
    .QN(ConfigBits_N[640])
);

config_latch Inst_frame15_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[639]),
    .QN(ConfigBits_N[639])
);

config_latch Inst_frame15_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[638]),
    .QN(ConfigBits_N[638])
);

config_latch Inst_frame15_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[637]),
    .QN(ConfigBits_N[637])
);

config_latch Inst_frame15_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[636]),
    .QN(ConfigBits_N[636])
);

config_latch Inst_frame15_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[635]),
    .QN(ConfigBits_N[635])
);

config_latch Inst_frame15_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[634]),
    .QN(ConfigBits_N[634])
);

config_latch Inst_frame15_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[633]),
    .QN(ConfigBits_N[633])
);

config_latch Inst_frame15_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[632]),
    .QN(ConfigBits_N[632])
);

config_latch Inst_frame15_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[631]),
    .QN(ConfigBits_N[631])
);

config_latch Inst_frame15_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[630]),
    .QN(ConfigBits_N[630])
);

config_latch Inst_frame15_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[629]),
    .QN(ConfigBits_N[629])
);

config_latch Inst_frame15_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[628]),
    .QN(ConfigBits_N[628])
);

config_latch Inst_frame15_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[627]),
    .QN(ConfigBits_N[627])
);

config_latch Inst_frame15_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[626]),
    .QN(ConfigBits_N[626])
);

config_latch Inst_frame15_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[625]),
    .QN(ConfigBits_N[625])
);

config_latch Inst_frame15_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[624]),
    .QN(ConfigBits_N[624])
);

config_latch Inst_frame15_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[623]),
    .QN(ConfigBits_N[623])
);

config_latch Inst_frame15_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[622]),
    .QN(ConfigBits_N[622])
);

config_latch Inst_frame15_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[621]),
    .QN(ConfigBits_N[621])
);

config_latch Inst_frame15_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[620]),
    .QN(ConfigBits_N[620])
);

config_latch Inst_frame15_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[619]),
    .QN(ConfigBits_N[619])
);

config_latch Inst_frame15_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[618]),
    .QN(ConfigBits_N[618])
);

config_latch Inst_frame15_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[617]),
    .QN(ConfigBits_N[617])
);

config_latch Inst_frame15_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_15),
    .Q(ConfigBits[616]),
    .QN(ConfigBits_N[616])
);

config_latch Inst_frame16_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[615]),
    .QN(ConfigBits_N[615])
);

config_latch Inst_frame16_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[614]),
    .QN(ConfigBits_N[614])
);

config_latch Inst_frame16_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[613]),
    .QN(ConfigBits_N[613])
);

config_latch Inst_frame16_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[612]),
    .QN(ConfigBits_N[612])
);

config_latch Inst_frame16_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[611]),
    .QN(ConfigBits_N[611])
);

config_latch Inst_frame16_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[610]),
    .QN(ConfigBits_N[610])
);

config_latch Inst_frame16_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[609]),
    .QN(ConfigBits_N[609])
);

config_latch Inst_frame16_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[608]),
    .QN(ConfigBits_N[608])
);

config_latch Inst_frame16_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[607]),
    .QN(ConfigBits_N[607])
);

config_latch Inst_frame16_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[606]),
    .QN(ConfigBits_N[606])
);

config_latch Inst_frame16_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[605]),
    .QN(ConfigBits_N[605])
);

config_latch Inst_frame16_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[604]),
    .QN(ConfigBits_N[604])
);

config_latch Inst_frame16_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[603]),
    .QN(ConfigBits_N[603])
);

config_latch Inst_frame16_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[602]),
    .QN(ConfigBits_N[602])
);

config_latch Inst_frame16_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[601]),
    .QN(ConfigBits_N[601])
);

config_latch Inst_frame16_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[600]),
    .QN(ConfigBits_N[600])
);

config_latch Inst_frame16_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[599]),
    .QN(ConfigBits_N[599])
);

config_latch Inst_frame16_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[598]),
    .QN(ConfigBits_N[598])
);

config_latch Inst_frame16_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[597]),
    .QN(ConfigBits_N[597])
);

config_latch Inst_frame16_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[596]),
    .QN(ConfigBits_N[596])
);

config_latch Inst_frame16_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[595]),
    .QN(ConfigBits_N[595])
);

config_latch Inst_frame16_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[594]),
    .QN(ConfigBits_N[594])
);

config_latch Inst_frame16_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[593]),
    .QN(ConfigBits_N[593])
);

config_latch Inst_frame16_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[592]),
    .QN(ConfigBits_N[592])
);

config_latch Inst_frame16_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[591]),
    .QN(ConfigBits_N[591])
);

config_latch Inst_frame16_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[590]),
    .QN(ConfigBits_N[590])
);

config_latch Inst_frame16_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[589]),
    .QN(ConfigBits_N[589])
);

config_latch Inst_frame16_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[588]),
    .QN(ConfigBits_N[588])
);

config_latch Inst_frame16_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[587]),
    .QN(ConfigBits_N[587])
);

config_latch Inst_frame16_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[586]),
    .QN(ConfigBits_N[586])
);

config_latch Inst_frame16_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[585]),
    .QN(ConfigBits_N[585])
);

config_latch Inst_frame16_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_16),
    .Q(ConfigBits[584]),
    .QN(ConfigBits_N[584])
);

config_latch Inst_frame17_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[583]),
    .QN(ConfigBits_N[583])
);

config_latch Inst_frame17_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[582]),
    .QN(ConfigBits_N[582])
);

config_latch Inst_frame17_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[581]),
    .QN(ConfigBits_N[581])
);

config_latch Inst_frame17_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[580]),
    .QN(ConfigBits_N[580])
);

config_latch Inst_frame17_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[579]),
    .QN(ConfigBits_N[579])
);

config_latch Inst_frame17_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[578]),
    .QN(ConfigBits_N[578])
);

config_latch Inst_frame17_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[577]),
    .QN(ConfigBits_N[577])
);

config_latch Inst_frame17_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[576]),
    .QN(ConfigBits_N[576])
);

config_latch Inst_frame17_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[575]),
    .QN(ConfigBits_N[575])
);

config_latch Inst_frame17_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[574]),
    .QN(ConfigBits_N[574])
);

config_latch Inst_frame17_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[573]),
    .QN(ConfigBits_N[573])
);

config_latch Inst_frame17_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[572]),
    .QN(ConfigBits_N[572])
);

config_latch Inst_frame17_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[571]),
    .QN(ConfigBits_N[571])
);

config_latch Inst_frame17_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[570]),
    .QN(ConfigBits_N[570])
);

config_latch Inst_frame17_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[569]),
    .QN(ConfigBits_N[569])
);

config_latch Inst_frame17_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[568]),
    .QN(ConfigBits_N[568])
);

config_latch Inst_frame17_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[567]),
    .QN(ConfigBits_N[567])
);

config_latch Inst_frame17_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[566]),
    .QN(ConfigBits_N[566])
);

config_latch Inst_frame17_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[565]),
    .QN(ConfigBits_N[565])
);

config_latch Inst_frame17_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[564]),
    .QN(ConfigBits_N[564])
);

config_latch Inst_frame17_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[563]),
    .QN(ConfigBits_N[563])
);

config_latch Inst_frame17_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[562]),
    .QN(ConfigBits_N[562])
);

config_latch Inst_frame17_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[561]),
    .QN(ConfigBits_N[561])
);

config_latch Inst_frame17_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[560]),
    .QN(ConfigBits_N[560])
);

config_latch Inst_frame17_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[559]),
    .QN(ConfigBits_N[559])
);

config_latch Inst_frame17_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[558]),
    .QN(ConfigBits_N[558])
);

config_latch Inst_frame17_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[557]),
    .QN(ConfigBits_N[557])
);

config_latch Inst_frame17_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[556]),
    .QN(ConfigBits_N[556])
);

config_latch Inst_frame17_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[555]),
    .QN(ConfigBits_N[555])
);

config_latch Inst_frame17_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[554]),
    .QN(ConfigBits_N[554])
);

config_latch Inst_frame17_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[553]),
    .QN(ConfigBits_N[553])
);

config_latch Inst_frame17_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_17),
    .Q(ConfigBits[552]),
    .QN(ConfigBits_N[552])
);

config_latch Inst_frame18_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[551]),
    .QN(ConfigBits_N[551])
);

config_latch Inst_frame18_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[550]),
    .QN(ConfigBits_N[550])
);

config_latch Inst_frame18_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[549]),
    .QN(ConfigBits_N[549])
);

config_latch Inst_frame18_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[548]),
    .QN(ConfigBits_N[548])
);

config_latch Inst_frame18_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[547]),
    .QN(ConfigBits_N[547])
);

config_latch Inst_frame18_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[546]),
    .QN(ConfigBits_N[546])
);

config_latch Inst_frame18_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[545]),
    .QN(ConfigBits_N[545])
);

config_latch Inst_frame18_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[544]),
    .QN(ConfigBits_N[544])
);

config_latch Inst_frame18_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[543]),
    .QN(ConfigBits_N[543])
);

config_latch Inst_frame18_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[542]),
    .QN(ConfigBits_N[542])
);

config_latch Inst_frame18_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[541]),
    .QN(ConfigBits_N[541])
);

config_latch Inst_frame18_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[540]),
    .QN(ConfigBits_N[540])
);

config_latch Inst_frame18_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[539]),
    .QN(ConfigBits_N[539])
);

config_latch Inst_frame18_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[538]),
    .QN(ConfigBits_N[538])
);

config_latch Inst_frame18_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[537]),
    .QN(ConfigBits_N[537])
);

config_latch Inst_frame18_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[536]),
    .QN(ConfigBits_N[536])
);

config_latch Inst_frame18_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[535]),
    .QN(ConfigBits_N[535])
);

config_latch Inst_frame18_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[534]),
    .QN(ConfigBits_N[534])
);

config_latch Inst_frame18_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[533]),
    .QN(ConfigBits_N[533])
);

config_latch Inst_frame18_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[532]),
    .QN(ConfigBits_N[532])
);

config_latch Inst_frame18_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[531]),
    .QN(ConfigBits_N[531])
);

config_latch Inst_frame18_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[530]),
    .QN(ConfigBits_N[530])
);

config_latch Inst_frame18_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[529]),
    .QN(ConfigBits_N[529])
);

config_latch Inst_frame18_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[528]),
    .QN(ConfigBits_N[528])
);

config_latch Inst_frame18_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[527]),
    .QN(ConfigBits_N[527])
);

config_latch Inst_frame18_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[526]),
    .QN(ConfigBits_N[526])
);

config_latch Inst_frame18_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[525]),
    .QN(ConfigBits_N[525])
);

config_latch Inst_frame18_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[524]),
    .QN(ConfigBits_N[524])
);

config_latch Inst_frame18_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[523]),
    .QN(ConfigBits_N[523])
);

config_latch Inst_frame18_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[522]),
    .QN(ConfigBits_N[522])
);

config_latch Inst_frame18_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[521]),
    .QN(ConfigBits_N[521])
);

config_latch Inst_frame18_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_18),
    .Q(ConfigBits[520]),
    .QN(ConfigBits_N[520])
);

config_latch Inst_frame19_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[519]),
    .QN(ConfigBits_N[519])
);

config_latch Inst_frame19_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[518]),
    .QN(ConfigBits_N[518])
);

config_latch Inst_frame19_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[517]),
    .QN(ConfigBits_N[517])
);

config_latch Inst_frame19_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[516]),
    .QN(ConfigBits_N[516])
);

config_latch Inst_frame19_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[515]),
    .QN(ConfigBits_N[515])
);

config_latch Inst_frame19_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[514]),
    .QN(ConfigBits_N[514])
);

config_latch Inst_frame19_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[513]),
    .QN(ConfigBits_N[513])
);

config_latch Inst_frame19_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[512]),
    .QN(ConfigBits_N[512])
);

config_latch Inst_frame19_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[511]),
    .QN(ConfigBits_N[511])
);

config_latch Inst_frame19_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[510]),
    .QN(ConfigBits_N[510])
);

config_latch Inst_frame19_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[509]),
    .QN(ConfigBits_N[509])
);

config_latch Inst_frame19_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[508]),
    .QN(ConfigBits_N[508])
);

config_latch Inst_frame19_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[507]),
    .QN(ConfigBits_N[507])
);

config_latch Inst_frame19_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[506]),
    .QN(ConfigBits_N[506])
);

config_latch Inst_frame19_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[505]),
    .QN(ConfigBits_N[505])
);

config_latch Inst_frame19_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[504]),
    .QN(ConfigBits_N[504])
);

config_latch Inst_frame19_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[503]),
    .QN(ConfigBits_N[503])
);

config_latch Inst_frame19_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[502]),
    .QN(ConfigBits_N[502])
);

config_latch Inst_frame19_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[501]),
    .QN(ConfigBits_N[501])
);

config_latch Inst_frame19_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[500]),
    .QN(ConfigBits_N[500])
);

config_latch Inst_frame19_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[499]),
    .QN(ConfigBits_N[499])
);

config_latch Inst_frame19_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[498]),
    .QN(ConfigBits_N[498])
);

config_latch Inst_frame19_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[497]),
    .QN(ConfigBits_N[497])
);

config_latch Inst_frame19_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[496]),
    .QN(ConfigBits_N[496])
);

config_latch Inst_frame19_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[495]),
    .QN(ConfigBits_N[495])
);

config_latch Inst_frame19_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[494]),
    .QN(ConfigBits_N[494])
);

config_latch Inst_frame19_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[493]),
    .QN(ConfigBits_N[493])
);

config_latch Inst_frame19_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[492]),
    .QN(ConfigBits_N[492])
);

config_latch Inst_frame19_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[491]),
    .QN(ConfigBits_N[491])
);

config_latch Inst_frame19_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[490]),
    .QN(ConfigBits_N[490])
);

config_latch Inst_frame19_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[489]),
    .QN(ConfigBits_N[489])
);

config_latch Inst_frame19_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_19),
    .Q(ConfigBits[488]),
    .QN(ConfigBits_N[488])
);

config_latch Inst_frame20_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[487]),
    .QN(ConfigBits_N[487])
);

config_latch Inst_frame20_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[486]),
    .QN(ConfigBits_N[486])
);

config_latch Inst_frame20_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[485]),
    .QN(ConfigBits_N[485])
);

config_latch Inst_frame20_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[484]),
    .QN(ConfigBits_N[484])
);

config_latch Inst_frame20_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[483]),
    .QN(ConfigBits_N[483])
);

config_latch Inst_frame20_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[482]),
    .QN(ConfigBits_N[482])
);

config_latch Inst_frame20_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[481]),
    .QN(ConfigBits_N[481])
);

config_latch Inst_frame20_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[480]),
    .QN(ConfigBits_N[480])
);

config_latch Inst_frame20_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[479]),
    .QN(ConfigBits_N[479])
);

config_latch Inst_frame20_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[478]),
    .QN(ConfigBits_N[478])
);

config_latch Inst_frame20_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[477]),
    .QN(ConfigBits_N[477])
);

config_latch Inst_frame20_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[476]),
    .QN(ConfigBits_N[476])
);

config_latch Inst_frame20_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[475]),
    .QN(ConfigBits_N[475])
);

config_latch Inst_frame20_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[474]),
    .QN(ConfigBits_N[474])
);

config_latch Inst_frame20_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[473]),
    .QN(ConfigBits_N[473])
);

config_latch Inst_frame20_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[472]),
    .QN(ConfigBits_N[472])
);

config_latch Inst_frame20_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[471]),
    .QN(ConfigBits_N[471])
);

config_latch Inst_frame20_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[470]),
    .QN(ConfigBits_N[470])
);

config_latch Inst_frame20_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[469]),
    .QN(ConfigBits_N[469])
);

config_latch Inst_frame20_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[468]),
    .QN(ConfigBits_N[468])
);

config_latch Inst_frame20_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[467]),
    .QN(ConfigBits_N[467])
);

config_latch Inst_frame20_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[466]),
    .QN(ConfigBits_N[466])
);

config_latch Inst_frame20_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[465]),
    .QN(ConfigBits_N[465])
);

config_latch Inst_frame20_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[464]),
    .QN(ConfigBits_N[464])
);

config_latch Inst_frame20_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[463]),
    .QN(ConfigBits_N[463])
);

config_latch Inst_frame20_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[462]),
    .QN(ConfigBits_N[462])
);

config_latch Inst_frame20_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[461]),
    .QN(ConfigBits_N[461])
);

config_latch Inst_frame20_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[460]),
    .QN(ConfigBits_N[460])
);

config_latch Inst_frame20_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[459]),
    .QN(ConfigBits_N[459])
);

config_latch Inst_frame20_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[458]),
    .QN(ConfigBits_N[458])
);

config_latch Inst_frame20_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[457]),
    .QN(ConfigBits_N[457])
);

config_latch Inst_frame20_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_20),
    .Q(ConfigBits[456]),
    .QN(ConfigBits_N[456])
);

config_latch Inst_frame21_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[455]),
    .QN(ConfigBits_N[455])
);

config_latch Inst_frame21_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[454]),
    .QN(ConfigBits_N[454])
);

config_latch Inst_frame21_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[453]),
    .QN(ConfigBits_N[453])
);

config_latch Inst_frame21_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[452]),
    .QN(ConfigBits_N[452])
);

config_latch Inst_frame21_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[451]),
    .QN(ConfigBits_N[451])
);

config_latch Inst_frame21_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[450]),
    .QN(ConfigBits_N[450])
);

config_latch Inst_frame21_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[449]),
    .QN(ConfigBits_N[449])
);

config_latch Inst_frame21_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[448]),
    .QN(ConfigBits_N[448])
);

config_latch Inst_frame21_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[447]),
    .QN(ConfigBits_N[447])
);

config_latch Inst_frame21_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[446]),
    .QN(ConfigBits_N[446])
);

config_latch Inst_frame21_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[445]),
    .QN(ConfigBits_N[445])
);

config_latch Inst_frame21_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[444]),
    .QN(ConfigBits_N[444])
);

config_latch Inst_frame21_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[443]),
    .QN(ConfigBits_N[443])
);

config_latch Inst_frame21_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[442]),
    .QN(ConfigBits_N[442])
);

config_latch Inst_frame21_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[441]),
    .QN(ConfigBits_N[441])
);

config_latch Inst_frame21_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[440]),
    .QN(ConfigBits_N[440])
);

config_latch Inst_frame21_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[439]),
    .QN(ConfigBits_N[439])
);

config_latch Inst_frame21_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[438]),
    .QN(ConfigBits_N[438])
);

config_latch Inst_frame21_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[437]),
    .QN(ConfigBits_N[437])
);

config_latch Inst_frame21_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[436]),
    .QN(ConfigBits_N[436])
);

config_latch Inst_frame21_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[435]),
    .QN(ConfigBits_N[435])
);

config_latch Inst_frame21_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[434]),
    .QN(ConfigBits_N[434])
);

config_latch Inst_frame21_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[433]),
    .QN(ConfigBits_N[433])
);

config_latch Inst_frame21_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[432]),
    .QN(ConfigBits_N[432])
);

config_latch Inst_frame21_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[431]),
    .QN(ConfigBits_N[431])
);

config_latch Inst_frame21_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[430]),
    .QN(ConfigBits_N[430])
);

config_latch Inst_frame21_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[429]),
    .QN(ConfigBits_N[429])
);

config_latch Inst_frame21_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[428]),
    .QN(ConfigBits_N[428])
);

config_latch Inst_frame21_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[427]),
    .QN(ConfigBits_N[427])
);

config_latch Inst_frame21_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[426]),
    .QN(ConfigBits_N[426])
);

config_latch Inst_frame21_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[425]),
    .QN(ConfigBits_N[425])
);

config_latch Inst_frame21_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_21),
    .Q(ConfigBits[424]),
    .QN(ConfigBits_N[424])
);

config_latch Inst_frame22_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[423]),
    .QN(ConfigBits_N[423])
);

config_latch Inst_frame22_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[422]),
    .QN(ConfigBits_N[422])
);

config_latch Inst_frame22_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[421]),
    .QN(ConfigBits_N[421])
);

config_latch Inst_frame22_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[420]),
    .QN(ConfigBits_N[420])
);

config_latch Inst_frame22_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[419]),
    .QN(ConfigBits_N[419])
);

config_latch Inst_frame22_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[418]),
    .QN(ConfigBits_N[418])
);

config_latch Inst_frame22_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[417]),
    .QN(ConfigBits_N[417])
);

config_latch Inst_frame22_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[416]),
    .QN(ConfigBits_N[416])
);

config_latch Inst_frame22_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[415]),
    .QN(ConfigBits_N[415])
);

config_latch Inst_frame22_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[414]),
    .QN(ConfigBits_N[414])
);

config_latch Inst_frame22_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[413]),
    .QN(ConfigBits_N[413])
);

config_latch Inst_frame22_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[412]),
    .QN(ConfigBits_N[412])
);

config_latch Inst_frame22_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[411]),
    .QN(ConfigBits_N[411])
);

config_latch Inst_frame22_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[410]),
    .QN(ConfigBits_N[410])
);

config_latch Inst_frame22_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[409]),
    .QN(ConfigBits_N[409])
);

config_latch Inst_frame22_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[408]),
    .QN(ConfigBits_N[408])
);

config_latch Inst_frame22_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[407]),
    .QN(ConfigBits_N[407])
);

config_latch Inst_frame22_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[406]),
    .QN(ConfigBits_N[406])
);

config_latch Inst_frame22_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[405]),
    .QN(ConfigBits_N[405])
);

config_latch Inst_frame22_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[404]),
    .QN(ConfigBits_N[404])
);

config_latch Inst_frame22_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[403]),
    .QN(ConfigBits_N[403])
);

config_latch Inst_frame22_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[402]),
    .QN(ConfigBits_N[402])
);

config_latch Inst_frame22_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[401]),
    .QN(ConfigBits_N[401])
);

config_latch Inst_frame22_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[400]),
    .QN(ConfigBits_N[400])
);

config_latch Inst_frame22_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[399]),
    .QN(ConfigBits_N[399])
);

config_latch Inst_frame22_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[398]),
    .QN(ConfigBits_N[398])
);

config_latch Inst_frame22_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[397]),
    .QN(ConfigBits_N[397])
);

config_latch Inst_frame22_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[396]),
    .QN(ConfigBits_N[396])
);

config_latch Inst_frame22_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[395]),
    .QN(ConfigBits_N[395])
);

config_latch Inst_frame22_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[394]),
    .QN(ConfigBits_N[394])
);

config_latch Inst_frame22_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[393]),
    .QN(ConfigBits_N[393])
);

config_latch Inst_frame22_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_22),
    .Q(ConfigBits[392]),
    .QN(ConfigBits_N[392])
);

config_latch Inst_frame23_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[391]),
    .QN(ConfigBits_N[391])
);

config_latch Inst_frame23_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[390]),
    .QN(ConfigBits_N[390])
);

config_latch Inst_frame23_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[389]),
    .QN(ConfigBits_N[389])
);

config_latch Inst_frame23_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[388]),
    .QN(ConfigBits_N[388])
);

config_latch Inst_frame23_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[387]),
    .QN(ConfigBits_N[387])
);

config_latch Inst_frame23_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[386]),
    .QN(ConfigBits_N[386])
);

config_latch Inst_frame23_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[385]),
    .QN(ConfigBits_N[385])
);

config_latch Inst_frame23_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[384]),
    .QN(ConfigBits_N[384])
);

config_latch Inst_frame23_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[383]),
    .QN(ConfigBits_N[383])
);

config_latch Inst_frame23_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[382]),
    .QN(ConfigBits_N[382])
);

config_latch Inst_frame23_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[381]),
    .QN(ConfigBits_N[381])
);

config_latch Inst_frame23_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[380]),
    .QN(ConfigBits_N[380])
);

config_latch Inst_frame23_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[379]),
    .QN(ConfigBits_N[379])
);

config_latch Inst_frame23_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[378]),
    .QN(ConfigBits_N[378])
);

config_latch Inst_frame23_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[377]),
    .QN(ConfigBits_N[377])
);

config_latch Inst_frame23_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[376]),
    .QN(ConfigBits_N[376])
);

config_latch Inst_frame23_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[375]),
    .QN(ConfigBits_N[375])
);

config_latch Inst_frame23_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[374]),
    .QN(ConfigBits_N[374])
);

config_latch Inst_frame23_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[373]),
    .QN(ConfigBits_N[373])
);

config_latch Inst_frame23_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[372]),
    .QN(ConfigBits_N[372])
);

config_latch Inst_frame23_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[371]),
    .QN(ConfigBits_N[371])
);

config_latch Inst_frame23_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[370]),
    .QN(ConfigBits_N[370])
);

config_latch Inst_frame23_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[369]),
    .QN(ConfigBits_N[369])
);

config_latch Inst_frame23_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[368]),
    .QN(ConfigBits_N[368])
);

config_latch Inst_frame23_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[367]),
    .QN(ConfigBits_N[367])
);

config_latch Inst_frame23_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[366]),
    .QN(ConfigBits_N[366])
);

config_latch Inst_frame23_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[365]),
    .QN(ConfigBits_N[365])
);

config_latch Inst_frame23_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[364]),
    .QN(ConfigBits_N[364])
);

config_latch Inst_frame23_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[363]),
    .QN(ConfigBits_N[363])
);

config_latch Inst_frame23_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[362]),
    .QN(ConfigBits_N[362])
);

config_latch Inst_frame23_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[361]),
    .QN(ConfigBits_N[361])
);

config_latch Inst_frame23_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_23),
    .Q(ConfigBits[360]),
    .QN(ConfigBits_N[360])
);

config_latch Inst_frame24_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[359]),
    .QN(ConfigBits_N[359])
);

config_latch Inst_frame24_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[358]),
    .QN(ConfigBits_N[358])
);

config_latch Inst_frame24_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[357]),
    .QN(ConfigBits_N[357])
);

config_latch Inst_frame24_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[356]),
    .QN(ConfigBits_N[356])
);

config_latch Inst_frame24_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[355]),
    .QN(ConfigBits_N[355])
);

config_latch Inst_frame24_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[354]),
    .QN(ConfigBits_N[354])
);

config_latch Inst_frame24_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[353]),
    .QN(ConfigBits_N[353])
);

config_latch Inst_frame24_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[352]),
    .QN(ConfigBits_N[352])
);

config_latch Inst_frame24_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[351]),
    .QN(ConfigBits_N[351])
);

config_latch Inst_frame24_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[350]),
    .QN(ConfigBits_N[350])
);

config_latch Inst_frame24_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[349]),
    .QN(ConfigBits_N[349])
);

config_latch Inst_frame24_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[348]),
    .QN(ConfigBits_N[348])
);

config_latch Inst_frame24_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[347]),
    .QN(ConfigBits_N[347])
);

config_latch Inst_frame24_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[346]),
    .QN(ConfigBits_N[346])
);

config_latch Inst_frame24_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[345]),
    .QN(ConfigBits_N[345])
);

config_latch Inst_frame24_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[344]),
    .QN(ConfigBits_N[344])
);

config_latch Inst_frame24_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[343]),
    .QN(ConfigBits_N[343])
);

config_latch Inst_frame24_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[342]),
    .QN(ConfigBits_N[342])
);

config_latch Inst_frame24_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[341]),
    .QN(ConfigBits_N[341])
);

config_latch Inst_frame24_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[340]),
    .QN(ConfigBits_N[340])
);

config_latch Inst_frame24_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[339]),
    .QN(ConfigBits_N[339])
);

config_latch Inst_frame24_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[338]),
    .QN(ConfigBits_N[338])
);

config_latch Inst_frame24_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[337]),
    .QN(ConfigBits_N[337])
);

config_latch Inst_frame24_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[336]),
    .QN(ConfigBits_N[336])
);

config_latch Inst_frame24_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[335]),
    .QN(ConfigBits_N[335])
);

config_latch Inst_frame24_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[334]),
    .QN(ConfigBits_N[334])
);

config_latch Inst_frame24_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[333]),
    .QN(ConfigBits_N[333])
);

config_latch Inst_frame24_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[332]),
    .QN(ConfigBits_N[332])
);

config_latch Inst_frame24_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[331]),
    .QN(ConfigBits_N[331])
);

config_latch Inst_frame24_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[330]),
    .QN(ConfigBits_N[330])
);

config_latch Inst_frame24_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[329]),
    .QN(ConfigBits_N[329])
);

config_latch Inst_frame24_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_24),
    .Q(ConfigBits[328]),
    .QN(ConfigBits_N[328])
);

config_latch Inst_frame25_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[327]),
    .QN(ConfigBits_N[327])
);

config_latch Inst_frame25_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[326]),
    .QN(ConfigBits_N[326])
);

config_latch Inst_frame25_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[325]),
    .QN(ConfigBits_N[325])
);

config_latch Inst_frame25_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[324]),
    .QN(ConfigBits_N[324])
);

config_latch Inst_frame25_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[323]),
    .QN(ConfigBits_N[323])
);

config_latch Inst_frame25_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[322]),
    .QN(ConfigBits_N[322])
);

config_latch Inst_frame25_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[321]),
    .QN(ConfigBits_N[321])
);

config_latch Inst_frame25_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[320]),
    .QN(ConfigBits_N[320])
);

config_latch Inst_frame25_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[319]),
    .QN(ConfigBits_N[319])
);

config_latch Inst_frame25_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[318]),
    .QN(ConfigBits_N[318])
);

config_latch Inst_frame25_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[317]),
    .QN(ConfigBits_N[317])
);

config_latch Inst_frame25_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[316]),
    .QN(ConfigBits_N[316])
);

config_latch Inst_frame25_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[315]),
    .QN(ConfigBits_N[315])
);

config_latch Inst_frame25_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[314]),
    .QN(ConfigBits_N[314])
);

config_latch Inst_frame25_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[313]),
    .QN(ConfigBits_N[313])
);

config_latch Inst_frame25_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[312]),
    .QN(ConfigBits_N[312])
);

config_latch Inst_frame25_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[311]),
    .QN(ConfigBits_N[311])
);

config_latch Inst_frame25_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[310]),
    .QN(ConfigBits_N[310])
);

config_latch Inst_frame25_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[309]),
    .QN(ConfigBits_N[309])
);

config_latch Inst_frame25_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[308]),
    .QN(ConfigBits_N[308])
);

config_latch Inst_frame25_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[307]),
    .QN(ConfigBits_N[307])
);

config_latch Inst_frame25_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[306]),
    .QN(ConfigBits_N[306])
);

config_latch Inst_frame25_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[305]),
    .QN(ConfigBits_N[305])
);

config_latch Inst_frame25_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[304]),
    .QN(ConfigBits_N[304])
);

config_latch Inst_frame25_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[303]),
    .QN(ConfigBits_N[303])
);

config_latch Inst_frame25_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[302]),
    .QN(ConfigBits_N[302])
);

config_latch Inst_frame25_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[301]),
    .QN(ConfigBits_N[301])
);

config_latch Inst_frame25_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[300]),
    .QN(ConfigBits_N[300])
);

config_latch Inst_frame25_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[299]),
    .QN(ConfigBits_N[299])
);

config_latch Inst_frame25_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[298]),
    .QN(ConfigBits_N[298])
);

config_latch Inst_frame25_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[297]),
    .QN(ConfigBits_N[297])
);

config_latch Inst_frame25_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_25),
    .Q(ConfigBits[296]),
    .QN(ConfigBits_N[296])
);

config_latch Inst_frame26_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[295]),
    .QN(ConfigBits_N[295])
);

config_latch Inst_frame26_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[294]),
    .QN(ConfigBits_N[294])
);

config_latch Inst_frame26_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[293]),
    .QN(ConfigBits_N[293])
);

config_latch Inst_frame26_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[292]),
    .QN(ConfigBits_N[292])
);

config_latch Inst_frame26_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[291]),
    .QN(ConfigBits_N[291])
);

config_latch Inst_frame26_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[290]),
    .QN(ConfigBits_N[290])
);

config_latch Inst_frame26_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[289]),
    .QN(ConfigBits_N[289])
);

config_latch Inst_frame26_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[288]),
    .QN(ConfigBits_N[288])
);

config_latch Inst_frame26_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[287]),
    .QN(ConfigBits_N[287])
);

config_latch Inst_frame26_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[286]),
    .QN(ConfigBits_N[286])
);

config_latch Inst_frame26_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[285]),
    .QN(ConfigBits_N[285])
);

config_latch Inst_frame26_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[284]),
    .QN(ConfigBits_N[284])
);

config_latch Inst_frame26_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[283]),
    .QN(ConfigBits_N[283])
);

config_latch Inst_frame26_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[282]),
    .QN(ConfigBits_N[282])
);

config_latch Inst_frame26_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[281]),
    .QN(ConfigBits_N[281])
);

config_latch Inst_frame26_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[280]),
    .QN(ConfigBits_N[280])
);

config_latch Inst_frame26_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[279]),
    .QN(ConfigBits_N[279])
);

config_latch Inst_frame26_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[278]),
    .QN(ConfigBits_N[278])
);

config_latch Inst_frame26_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[277]),
    .QN(ConfigBits_N[277])
);

config_latch Inst_frame26_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[276]),
    .QN(ConfigBits_N[276])
);

config_latch Inst_frame26_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[275]),
    .QN(ConfigBits_N[275])
);

config_latch Inst_frame26_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[274]),
    .QN(ConfigBits_N[274])
);

config_latch Inst_frame26_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[273]),
    .QN(ConfigBits_N[273])
);

config_latch Inst_frame26_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[272]),
    .QN(ConfigBits_N[272])
);

config_latch Inst_frame26_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[271]),
    .QN(ConfigBits_N[271])
);

config_latch Inst_frame26_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[270]),
    .QN(ConfigBits_N[270])
);

config_latch Inst_frame26_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[269]),
    .QN(ConfigBits_N[269])
);

config_latch Inst_frame26_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[268]),
    .QN(ConfigBits_N[268])
);

config_latch Inst_frame26_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[267]),
    .QN(ConfigBits_N[267])
);

config_latch Inst_frame26_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[266]),
    .QN(ConfigBits_N[266])
);

config_latch Inst_frame26_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[265]),
    .QN(ConfigBits_N[265])
);

config_latch Inst_frame26_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_26),
    .Q(ConfigBits[264]),
    .QN(ConfigBits_N[264])
);

config_latch Inst_frame27_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[263]),
    .QN(ConfigBits_N[263])
);

config_latch Inst_frame27_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[262]),
    .QN(ConfigBits_N[262])
);

config_latch Inst_frame27_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[261]),
    .QN(ConfigBits_N[261])
);

config_latch Inst_frame27_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[260]),
    .QN(ConfigBits_N[260])
);

config_latch Inst_frame27_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[259]),
    .QN(ConfigBits_N[259])
);

config_latch Inst_frame27_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[258]),
    .QN(ConfigBits_N[258])
);

config_latch Inst_frame27_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[257]),
    .QN(ConfigBits_N[257])
);

config_latch Inst_frame27_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[256]),
    .QN(ConfigBits_N[256])
);

config_latch Inst_frame27_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[255]),
    .QN(ConfigBits_N[255])
);

config_latch Inst_frame27_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[254]),
    .QN(ConfigBits_N[254])
);

config_latch Inst_frame27_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[253]),
    .QN(ConfigBits_N[253])
);

config_latch Inst_frame27_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[252]),
    .QN(ConfigBits_N[252])
);

config_latch Inst_frame27_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[251]),
    .QN(ConfigBits_N[251])
);

config_latch Inst_frame27_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[250]),
    .QN(ConfigBits_N[250])
);

config_latch Inst_frame27_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[249]),
    .QN(ConfigBits_N[249])
);

config_latch Inst_frame27_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[248]),
    .QN(ConfigBits_N[248])
);

config_latch Inst_frame27_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[247]),
    .QN(ConfigBits_N[247])
);

config_latch Inst_frame27_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[246]),
    .QN(ConfigBits_N[246])
);

config_latch Inst_frame27_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[245]),
    .QN(ConfigBits_N[245])
);

config_latch Inst_frame27_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[244]),
    .QN(ConfigBits_N[244])
);

config_latch Inst_frame27_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[243]),
    .QN(ConfigBits_N[243])
);

config_latch Inst_frame27_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[242]),
    .QN(ConfigBits_N[242])
);

config_latch Inst_frame27_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[241]),
    .QN(ConfigBits_N[241])
);

config_latch Inst_frame27_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[240]),
    .QN(ConfigBits_N[240])
);

config_latch Inst_frame27_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[239]),
    .QN(ConfigBits_N[239])
);

config_latch Inst_frame27_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[238]),
    .QN(ConfigBits_N[238])
);

config_latch Inst_frame27_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[237]),
    .QN(ConfigBits_N[237])
);

config_latch Inst_frame27_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[236]),
    .QN(ConfigBits_N[236])
);

config_latch Inst_frame27_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[235]),
    .QN(ConfigBits_N[235])
);

config_latch Inst_frame27_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[234]),
    .QN(ConfigBits_N[234])
);

config_latch Inst_frame27_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[233]),
    .QN(ConfigBits_N[233])
);

config_latch Inst_frame27_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_27),
    .Q(ConfigBits[232]),
    .QN(ConfigBits_N[232])
);

config_latch Inst_frame28_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[231]),
    .QN(ConfigBits_N[231])
);

config_latch Inst_frame28_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[230]),
    .QN(ConfigBits_N[230])
);

config_latch Inst_frame28_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[229]),
    .QN(ConfigBits_N[229])
);

config_latch Inst_frame28_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[228]),
    .QN(ConfigBits_N[228])
);

config_latch Inst_frame28_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[227]),
    .QN(ConfigBits_N[227])
);

config_latch Inst_frame28_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[226]),
    .QN(ConfigBits_N[226])
);

config_latch Inst_frame28_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[225]),
    .QN(ConfigBits_N[225])
);

config_latch Inst_frame28_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[224]),
    .QN(ConfigBits_N[224])
);

config_latch Inst_frame28_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[223]),
    .QN(ConfigBits_N[223])
);

config_latch Inst_frame28_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[222]),
    .QN(ConfigBits_N[222])
);

config_latch Inst_frame28_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[221]),
    .QN(ConfigBits_N[221])
);

config_latch Inst_frame28_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[220]),
    .QN(ConfigBits_N[220])
);

config_latch Inst_frame28_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[219]),
    .QN(ConfigBits_N[219])
);

config_latch Inst_frame28_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[218]),
    .QN(ConfigBits_N[218])
);

config_latch Inst_frame28_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[217]),
    .QN(ConfigBits_N[217])
);

config_latch Inst_frame28_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[216]),
    .QN(ConfigBits_N[216])
);

config_latch Inst_frame28_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[215]),
    .QN(ConfigBits_N[215])
);

config_latch Inst_frame28_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[214]),
    .QN(ConfigBits_N[214])
);

config_latch Inst_frame28_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[213]),
    .QN(ConfigBits_N[213])
);

config_latch Inst_frame28_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[212]),
    .QN(ConfigBits_N[212])
);

config_latch Inst_frame28_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[211]),
    .QN(ConfigBits_N[211])
);

config_latch Inst_frame28_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[210]),
    .QN(ConfigBits_N[210])
);

config_latch Inst_frame28_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[209]),
    .QN(ConfigBits_N[209])
);

config_latch Inst_frame28_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[208]),
    .QN(ConfigBits_N[208])
);

config_latch Inst_frame28_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[207]),
    .QN(ConfigBits_N[207])
);

config_latch Inst_frame28_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[206]),
    .QN(ConfigBits_N[206])
);

config_latch Inst_frame28_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[205]),
    .QN(ConfigBits_N[205])
);

config_latch Inst_frame28_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[204]),
    .QN(ConfigBits_N[204])
);

config_latch Inst_frame28_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[203]),
    .QN(ConfigBits_N[203])
);

config_latch Inst_frame28_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[202]),
    .QN(ConfigBits_N[202])
);

config_latch Inst_frame28_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[201]),
    .QN(ConfigBits_N[201])
);

config_latch Inst_frame28_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_28),
    .Q(ConfigBits[200]),
    .QN(ConfigBits_N[200])
);

config_latch Inst_frame29_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[199]),
    .QN(ConfigBits_N[199])
);

config_latch Inst_frame29_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[198]),
    .QN(ConfigBits_N[198])
);

config_latch Inst_frame29_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[197]),
    .QN(ConfigBits_N[197])
);

config_latch Inst_frame29_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[196]),
    .QN(ConfigBits_N[196])
);

config_latch Inst_frame29_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[195]),
    .QN(ConfigBits_N[195])
);

config_latch Inst_frame29_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[194]),
    .QN(ConfigBits_N[194])
);

config_latch Inst_frame29_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[193]),
    .QN(ConfigBits_N[193])
);

config_latch Inst_frame29_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[192]),
    .QN(ConfigBits_N[192])
);

config_latch Inst_frame29_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[191]),
    .QN(ConfigBits_N[191])
);

config_latch Inst_frame29_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[190]),
    .QN(ConfigBits_N[190])
);

config_latch Inst_frame29_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[189]),
    .QN(ConfigBits_N[189])
);

config_latch Inst_frame29_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[188]),
    .QN(ConfigBits_N[188])
);

config_latch Inst_frame29_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[187]),
    .QN(ConfigBits_N[187])
);

config_latch Inst_frame29_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[186]),
    .QN(ConfigBits_N[186])
);

config_latch Inst_frame29_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[185]),
    .QN(ConfigBits_N[185])
);

config_latch Inst_frame29_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[184]),
    .QN(ConfigBits_N[184])
);

config_latch Inst_frame29_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[183]),
    .QN(ConfigBits_N[183])
);

config_latch Inst_frame29_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[182]),
    .QN(ConfigBits_N[182])
);

config_latch Inst_frame29_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[181]),
    .QN(ConfigBits_N[181])
);

config_latch Inst_frame29_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[180]),
    .QN(ConfigBits_N[180])
);

config_latch Inst_frame29_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[179]),
    .QN(ConfigBits_N[179])
);

config_latch Inst_frame29_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[178]),
    .QN(ConfigBits_N[178])
);

config_latch Inst_frame29_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[177]),
    .QN(ConfigBits_N[177])
);

config_latch Inst_frame29_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[176]),
    .QN(ConfigBits_N[176])
);

config_latch Inst_frame29_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[175]),
    .QN(ConfigBits_N[175])
);

config_latch Inst_frame29_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[174]),
    .QN(ConfigBits_N[174])
);

config_latch Inst_frame29_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[173]),
    .QN(ConfigBits_N[173])
);

config_latch Inst_frame29_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[172]),
    .QN(ConfigBits_N[172])
);

config_latch Inst_frame29_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[171]),
    .QN(ConfigBits_N[171])
);

config_latch Inst_frame29_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[170]),
    .QN(ConfigBits_N[170])
);

config_latch Inst_frame29_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[169]),
    .QN(ConfigBits_N[169])
);

config_latch Inst_frame29_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_29),
    .Q(ConfigBits[168]),
    .QN(ConfigBits_N[168])
);

config_latch Inst_frame30_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[167]),
    .QN(ConfigBits_N[167])
);

config_latch Inst_frame30_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[166]),
    .QN(ConfigBits_N[166])
);

config_latch Inst_frame30_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[165]),
    .QN(ConfigBits_N[165])
);

config_latch Inst_frame30_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[164]),
    .QN(ConfigBits_N[164])
);

config_latch Inst_frame30_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[163]),
    .QN(ConfigBits_N[163])
);

config_latch Inst_frame30_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[162]),
    .QN(ConfigBits_N[162])
);

config_latch Inst_frame30_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[161]),
    .QN(ConfigBits_N[161])
);

config_latch Inst_frame30_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[160]),
    .QN(ConfigBits_N[160])
);

config_latch Inst_frame30_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[159]),
    .QN(ConfigBits_N[159])
);

config_latch Inst_frame30_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[158]),
    .QN(ConfigBits_N[158])
);

config_latch Inst_frame30_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[157]),
    .QN(ConfigBits_N[157])
);

config_latch Inst_frame30_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[156]),
    .QN(ConfigBits_N[156])
);

config_latch Inst_frame30_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[155]),
    .QN(ConfigBits_N[155])
);

config_latch Inst_frame30_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[154]),
    .QN(ConfigBits_N[154])
);

config_latch Inst_frame30_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[153]),
    .QN(ConfigBits_N[153])
);

config_latch Inst_frame30_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[152]),
    .QN(ConfigBits_N[152])
);

config_latch Inst_frame30_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[151]),
    .QN(ConfigBits_N[151])
);

config_latch Inst_frame30_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[150]),
    .QN(ConfigBits_N[150])
);

config_latch Inst_frame30_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[149]),
    .QN(ConfigBits_N[149])
);

config_latch Inst_frame30_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[148]),
    .QN(ConfigBits_N[148])
);

config_latch Inst_frame30_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[147]),
    .QN(ConfigBits_N[147])
);

config_latch Inst_frame30_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[146]),
    .QN(ConfigBits_N[146])
);

config_latch Inst_frame30_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[145]),
    .QN(ConfigBits_N[145])
);

config_latch Inst_frame30_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[144]),
    .QN(ConfigBits_N[144])
);

config_latch Inst_frame30_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[143]),
    .QN(ConfigBits_N[143])
);

config_latch Inst_frame30_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[142]),
    .QN(ConfigBits_N[142])
);

config_latch Inst_frame30_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[141]),
    .QN(ConfigBits_N[141])
);

config_latch Inst_frame30_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[140]),
    .QN(ConfigBits_N[140])
);

config_latch Inst_frame30_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[139]),
    .QN(ConfigBits_N[139])
);

config_latch Inst_frame30_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[138]),
    .QN(ConfigBits_N[138])
);

config_latch Inst_frame30_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[137]),
    .QN(ConfigBits_N[137])
);

config_latch Inst_frame30_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_30),
    .Q(ConfigBits[136]),
    .QN(ConfigBits_N[136])
);

config_latch Inst_frame31_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[135]),
    .QN(ConfigBits_N[135])
);

config_latch Inst_frame31_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[134]),
    .QN(ConfigBits_N[134])
);

config_latch Inst_frame31_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[133]),
    .QN(ConfigBits_N[133])
);

config_latch Inst_frame31_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[132]),
    .QN(ConfigBits_N[132])
);

config_latch Inst_frame31_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[131]),
    .QN(ConfigBits_N[131])
);

config_latch Inst_frame31_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[130]),
    .QN(ConfigBits_N[130])
);

config_latch Inst_frame31_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[129]),
    .QN(ConfigBits_N[129])
);

config_latch Inst_frame31_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[128]),
    .QN(ConfigBits_N[128])
);

config_latch Inst_frame31_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[127]),
    .QN(ConfigBits_N[127])
);

config_latch Inst_frame31_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[126]),
    .QN(ConfigBits_N[126])
);

config_latch Inst_frame31_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[125]),
    .QN(ConfigBits_N[125])
);

config_latch Inst_frame31_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[124]),
    .QN(ConfigBits_N[124])
);

config_latch Inst_frame31_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[123]),
    .QN(ConfigBits_N[123])
);

config_latch Inst_frame31_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[122]),
    .QN(ConfigBits_N[122])
);

config_latch Inst_frame31_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[121]),
    .QN(ConfigBits_N[121])
);

config_latch Inst_frame31_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[120]),
    .QN(ConfigBits_N[120])
);

config_latch Inst_frame31_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[119]),
    .QN(ConfigBits_N[119])
);

config_latch Inst_frame31_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[118]),
    .QN(ConfigBits_N[118])
);

config_latch Inst_frame31_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[117]),
    .QN(ConfigBits_N[117])
);

config_latch Inst_frame31_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[116]),
    .QN(ConfigBits_N[116])
);

config_latch Inst_frame31_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[115]),
    .QN(ConfigBits_N[115])
);

config_latch Inst_frame31_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[114]),
    .QN(ConfigBits_N[114])
);

config_latch Inst_frame31_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[113]),
    .QN(ConfigBits_N[113])
);

config_latch Inst_frame31_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[112]),
    .QN(ConfigBits_N[112])
);

config_latch Inst_frame31_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[111]),
    .QN(ConfigBits_N[111])
);

config_latch Inst_frame31_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[110]),
    .QN(ConfigBits_N[110])
);

config_latch Inst_frame31_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[109]),
    .QN(ConfigBits_N[109])
);

config_latch Inst_frame31_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[108]),
    .QN(ConfigBits_N[108])
);

config_latch Inst_frame31_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[107]),
    .QN(ConfigBits_N[107])
);

config_latch Inst_frame31_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[106]),
    .QN(ConfigBits_N[106])
);

config_latch Inst_frame31_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[105]),
    .QN(ConfigBits_N[105])
);

config_latch Inst_frame31_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_31),
    .Q(ConfigBits[104]),
    .QN(ConfigBits_N[104])
);

config_latch Inst_frame32_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[103]),
    .QN(ConfigBits_N[103])
);

config_latch Inst_frame32_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[102]),
    .QN(ConfigBits_N[102])
);

config_latch Inst_frame32_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[101]),
    .QN(ConfigBits_N[101])
);

config_latch Inst_frame32_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[100]),
    .QN(ConfigBits_N[100])
);

config_latch Inst_frame32_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[99]),
    .QN(ConfigBits_N[99])
);

config_latch Inst_frame32_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[98]),
    .QN(ConfigBits_N[98])
);

config_latch Inst_frame32_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[97]),
    .QN(ConfigBits_N[97])
);

config_latch Inst_frame32_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[96]),
    .QN(ConfigBits_N[96])
);

config_latch Inst_frame32_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[95]),
    .QN(ConfigBits_N[95])
);

config_latch Inst_frame32_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[94]),
    .QN(ConfigBits_N[94])
);

config_latch Inst_frame32_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[93]),
    .QN(ConfigBits_N[93])
);

config_latch Inst_frame32_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[92]),
    .QN(ConfigBits_N[92])
);

config_latch Inst_frame32_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[91]),
    .QN(ConfigBits_N[91])
);

config_latch Inst_frame32_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[90]),
    .QN(ConfigBits_N[90])
);

config_latch Inst_frame32_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[89]),
    .QN(ConfigBits_N[89])
);

config_latch Inst_frame32_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[88]),
    .QN(ConfigBits_N[88])
);

config_latch Inst_frame32_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[87]),
    .QN(ConfigBits_N[87])
);

config_latch Inst_frame32_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[86]),
    .QN(ConfigBits_N[86])
);

config_latch Inst_frame32_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[85]),
    .QN(ConfigBits_N[85])
);

config_latch Inst_frame32_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[84]),
    .QN(ConfigBits_N[84])
);

config_latch Inst_frame32_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[83]),
    .QN(ConfigBits_N[83])
);

config_latch Inst_frame32_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[82]),
    .QN(ConfigBits_N[82])
);

config_latch Inst_frame32_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[81]),
    .QN(ConfigBits_N[81])
);

config_latch Inst_frame32_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[80]),
    .QN(ConfigBits_N[80])
);

config_latch Inst_frame32_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[79]),
    .QN(ConfigBits_N[79])
);

config_latch Inst_frame32_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[78]),
    .QN(ConfigBits_N[78])
);

config_latch Inst_frame32_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[77]),
    .QN(ConfigBits_N[77])
);

config_latch Inst_frame32_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[76]),
    .QN(ConfigBits_N[76])
);

config_latch Inst_frame32_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[75]),
    .QN(ConfigBits_N[75])
);

config_latch Inst_frame32_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[74]),
    .QN(ConfigBits_N[74])
);

config_latch Inst_frame32_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[73]),
    .QN(ConfigBits_N[73])
);

config_latch Inst_frame32_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_32),
    .Q(ConfigBits[72]),
    .QN(ConfigBits_N[72])
);

config_latch Inst_frame33_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[71]),
    .QN(ConfigBits_N[71])
);

config_latch Inst_frame33_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[70]),
    .QN(ConfigBits_N[70])
);

config_latch Inst_frame33_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[69]),
    .QN(ConfigBits_N[69])
);

config_latch Inst_frame33_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[68]),
    .QN(ConfigBits_N[68])
);

config_latch Inst_frame33_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[67]),
    .QN(ConfigBits_N[67])
);

config_latch Inst_frame33_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[66]),
    .QN(ConfigBits_N[66])
);

config_latch Inst_frame33_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[65]),
    .QN(ConfigBits_N[65])
);

config_latch Inst_frame33_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[64]),
    .QN(ConfigBits_N[64])
);

config_latch Inst_frame33_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[63]),
    .QN(ConfigBits_N[63])
);

config_latch Inst_frame33_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[62]),
    .QN(ConfigBits_N[62])
);

config_latch Inst_frame33_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[61]),
    .QN(ConfigBits_N[61])
);

config_latch Inst_frame33_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[60]),
    .QN(ConfigBits_N[60])
);

config_latch Inst_frame33_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[59]),
    .QN(ConfigBits_N[59])
);

config_latch Inst_frame33_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[58]),
    .QN(ConfigBits_N[58])
);

config_latch Inst_frame33_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[57]),
    .QN(ConfigBits_N[57])
);

config_latch Inst_frame33_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[56]),
    .QN(ConfigBits_N[56])
);

config_latch Inst_frame33_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[55]),
    .QN(ConfigBits_N[55])
);

config_latch Inst_frame33_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[54]),
    .QN(ConfigBits_N[54])
);

config_latch Inst_frame33_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[53]),
    .QN(ConfigBits_N[53])
);

config_latch Inst_frame33_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[52]),
    .QN(ConfigBits_N[52])
);

config_latch Inst_frame33_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[51]),
    .QN(ConfigBits_N[51])
);

config_latch Inst_frame33_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[50]),
    .QN(ConfigBits_N[50])
);

config_latch Inst_frame33_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[49]),
    .QN(ConfigBits_N[49])
);

config_latch Inst_frame33_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[48]),
    .QN(ConfigBits_N[48])
);

config_latch Inst_frame33_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[47]),
    .QN(ConfigBits_N[47])
);

config_latch Inst_frame33_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[46]),
    .QN(ConfigBits_N[46])
);

config_latch Inst_frame33_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[45]),
    .QN(ConfigBits_N[45])
);

config_latch Inst_frame33_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[44]),
    .QN(ConfigBits_N[44])
);

config_latch Inst_frame33_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[43]),
    .QN(ConfigBits_N[43])
);

config_latch Inst_frame33_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[42]),
    .QN(ConfigBits_N[42])
);

config_latch Inst_frame33_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[41]),
    .QN(ConfigBits_N[41])
);

config_latch Inst_frame33_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_33),
    .Q(ConfigBits[40]),
    .QN(ConfigBits_N[40])
);

config_latch Inst_frame34_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[39]),
    .QN(ConfigBits_N[39])
);

config_latch Inst_frame34_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[38]),
    .QN(ConfigBits_N[38])
);

config_latch Inst_frame34_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[37]),
    .QN(ConfigBits_N[37])
);

config_latch Inst_frame34_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[36]),
    .QN(ConfigBits_N[36])
);

config_latch Inst_frame34_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[35]),
    .QN(ConfigBits_N[35])
);

config_latch Inst_frame34_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[34]),
    .QN(ConfigBits_N[34])
);

config_latch Inst_frame34_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[33]),
    .QN(ConfigBits_N[33])
);

config_latch Inst_frame34_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[32]),
    .QN(ConfigBits_N[32])
);

config_latch Inst_frame34_bit23 (
    .D(FrameData[23]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[31]),
    .QN(ConfigBits_N[31])
);

config_latch Inst_frame34_bit22 (
    .D(FrameData[22]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[30]),
    .QN(ConfigBits_N[30])
);

config_latch Inst_frame34_bit21 (
    .D(FrameData[21]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[29]),
    .QN(ConfigBits_N[29])
);

config_latch Inst_frame34_bit20 (
    .D(FrameData[20]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[28]),
    .QN(ConfigBits_N[28])
);

config_latch Inst_frame34_bit19 (
    .D(FrameData[19]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[27]),
    .QN(ConfigBits_N[27])
);

config_latch Inst_frame34_bit18 (
    .D(FrameData[18]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[26]),
    .QN(ConfigBits_N[26])
);

config_latch Inst_frame34_bit17 (
    .D(FrameData[17]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[25]),
    .QN(ConfigBits_N[25])
);

config_latch Inst_frame34_bit16 (
    .D(FrameData[16]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[24]),
    .QN(ConfigBits_N[24])
);

config_latch Inst_frame34_bit15 (
    .D(FrameData[15]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[23]),
    .QN(ConfigBits_N[23])
);

config_latch Inst_frame34_bit14 (
    .D(FrameData[14]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[22]),
    .QN(ConfigBits_N[22])
);

config_latch Inst_frame34_bit13 (
    .D(FrameData[13]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[21]),
    .QN(ConfigBits_N[21])
);

config_latch Inst_frame34_bit12 (
    .D(FrameData[12]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[20]),
    .QN(ConfigBits_N[20])
);

config_latch Inst_frame34_bit11 (
    .D(FrameData[11]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[19]),
    .QN(ConfigBits_N[19])
);

config_latch Inst_frame34_bit10 (
    .D(FrameData[10]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[18]),
    .QN(ConfigBits_N[18])
);

config_latch Inst_frame34_bit9 (
    .D(FrameData[9]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[17]),
    .QN(ConfigBits_N[17])
);

config_latch Inst_frame34_bit8 (
    .D(FrameData[8]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[16]),
    .QN(ConfigBits_N[16])
);

config_latch Inst_frame34_bit7 (
    .D(FrameData[7]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[15]),
    .QN(ConfigBits_N[15])
);

config_latch Inst_frame34_bit6 (
    .D(FrameData[6]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[14]),
    .QN(ConfigBits_N[14])
);

config_latch Inst_frame34_bit5 (
    .D(FrameData[5]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[13]),
    .QN(ConfigBits_N[13])
);

config_latch Inst_frame34_bit4 (
    .D(FrameData[4]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[12]),
    .QN(ConfigBits_N[12])
);

config_latch Inst_frame34_bit3 (
    .D(FrameData[3]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[11]),
    .QN(ConfigBits_N[11])
);

config_latch Inst_frame34_bit2 (
    .D(FrameData[2]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[10]),
    .QN(ConfigBits_N[10])
);

config_latch Inst_frame34_bit1 (
    .D(FrameData[1]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[9]),
    .QN(ConfigBits_N[9])
);

config_latch Inst_frame34_bit0 (
    .D(FrameData[0]),
    .E(DecodedFrameStrobe_34),
    .Q(ConfigBits[8]),
    .QN(ConfigBits_N[8])
);

config_latch Inst_frame35_bit31 (
    .D(FrameData[31]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[7]),
    .QN(ConfigBits_N[7])
);

config_latch Inst_frame35_bit30 (
    .D(FrameData[30]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[6]),
    .QN(ConfigBits_N[6])
);

config_latch Inst_frame35_bit29 (
    .D(FrameData[29]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[5]),
    .QN(ConfigBits_N[5])
);

config_latch Inst_frame35_bit28 (
    .D(FrameData[28]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[4]),
    .QN(ConfigBits_N[4])
);

config_latch Inst_frame35_bit27 (
    .D(FrameData[27]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[3]),
    .QN(ConfigBits_N[3])
);

config_latch Inst_frame35_bit26 (
    .D(FrameData[26]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[2]),
    .QN(ConfigBits_N[2])
);

config_latch Inst_frame35_bit25 (
    .D(FrameData[25]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[1]),
    .QN(ConfigBits_N[1])
);

config_latch Inst_frame35_bit24 (
    .D(FrameData[24]),
    .E(DecodedFrameStrobe_35),
    .Q(ConfigBits[0]),
    .QN(ConfigBits_N[0])
);

`endif
endmodule