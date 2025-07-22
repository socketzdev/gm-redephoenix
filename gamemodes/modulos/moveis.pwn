#if defined _MODULE_vsapartment
	#endinput
#endif
#define _MODULE_vsapartment

//------------------------------------------------------------------------------

static const Float:SELECTION_BASE_X = 57.8;
static const Float:SELECTION_BASE_Y = 70.7;

//------------------------------------------------------------------------------

// Category IDs
enum
{
    CATEGORY_TABLES,
    CATEGORY_ELETRO,
    CATEGORY_COUCH,
    CATEGORY_KITCHEN,
    CATEGORY_BATH,
    CATEGORY_DECO,
    CATEGORY_BEDS,
    CATEGORY_CHAIR,
    CATEGORY_PLANTS,
    CATEGORY_DOORS,
    CATEGORY_LIGHT,
    CATEGORY_FRAMES,
    CATEGORY_LIFE
}

// Category names
new gCategoryName[][] =
{
    {"Mesas - Armarios"},
	{"Eletrodomesticos"},
	{"Sofas"},
	{"Cozinha"},
    {"Banheiro"},
	{"Decorativo"},
	{"Camas"},
	{"Cadeiras"},
    {"Plantas"},
    {"Portas"},
    {"Luzes"},
    {"Quadros"},
    {"Vivencia"}
};

// Description
new gCategoryDesc[][] =
{
	{"Mesas são estruturas, geralmente de madeiras, e possue superfície circular ou com quatros cantos. são utilizadas para armazenar objetos em sua superfície ou até mesmo para decoração."},
	{"Eletrodométicos são produtos da linha branca e eletroeletrônicos que possuem utilidades no dia-a-dia, como TVs, rádio, ar-condicionado e etc..."},
	{"Sofás são estruturas acolchoadas de 2 a 3 lugares que são utilizados para sentar. (algumas crianças gostam de pular em cima dele)."},
	{"Dizem que a cozinha é o melhor lugar da casa, pois, só vem coisa boa de lá. Geralmente se encontra o fogão, geladeira, freezer, bancadas e etc..."},
	{"Banheiro é o lugar do qual você faz suas necessidades. Mas isto não quer dizer que ele tem que ser feio. Por isto, aqui nesta categoria você vai encontrar privadas, pias, espelhos e etc..."},
	{"Decorativos é uma categoria que abrange quadros, fotos e estruturas que podem fazer seu apartamento um lugar mais atrativo."},
	{"Camas é onde você faz sesgo! Então compre muitas camas!"},
	{"Cadeiras geralmente são compostas de 4 'pernas' e são utilizadas para você sentar. Apenas tenha a certeza de comprar uma de boa qualidade para não acabar parando no chão."},
	{"Plantas são criaturas que estão na Terra desde quando a Terra não era Terra. Plantas são ótimas para decorações de cantos ou até mesmo em cima de uma mesa. Você deveria tentar!"},
    {"Uma porta é geralmente entendida como uma abertura em um elemento de alta arquitetínica, como uma parede, permitindo a passagem de pessoas de um ambiente para outro."},
    {"Luz é uma forma de radiação eletromagnética cuja frequência é visível ao olho humano."},
    {"O quadro é uma das formas mais antigas e tradicionais de decorar."},
    {"Objetos que são utilizados no seu dia a dia."}
};

// Category preview
new gCategoryPreview[] =
{
    2021,
    2596,
    1704,
    2156,
    2528,
    2627,
    2299,
    2356,
    646,
    1491,
    19124,
    2282,
    2813
};

// BalcÃµes / Mesas / ArmÃ¡rios
new g_obj_tables[][] =
{
    {2030, 100},
    {2086, 100},
    {936,  100},
    {937,  100},
    {941,  100},
    {1737, 100},
    {1770, 100},
    {1813, 100},
    {1814, 100},
    {1815, 100},
    {1816, 100},
    {1817, 100},
    {1818, 100},
    {1819, 100},
    {1820, 100},
    {1821, 100},
    {1822, 100},
    {1823, 100},
    {2024, 100},
    {2029, 100},
    {2031, 100},
    {2081, 100},
    {2082, 100},
    {2083, 100},
    {2084, 100},
    {2205, 100},
    {2206, 100},
    {2308, 100},
    {2311, 100},
    {2032, 100},
    {2080, 100},
    {2110, 100},
    {2119, 100},
    {2126, 100},
    {2208, 100},
    {2568, 200},
    {2617, 100},
    {15037, 300},
    {1433, 100},
    {1516, 100},
    {2111, 100},
    {2112, 100},
    {2109, 100},
    {2115, 100},
    {2116, 100},
    {2333, 100},
    {2185, 1000},
    {2117, 100},
    {2118, 100},
    {2234, 100},
    {2235, 100},
    {2236, 100},
    {2357, 100},
    {2418, 100},
    {2419, 100},
    {2562, 100},
    {2569, 200},
    {2570, 300},
    {1827, 100},
    {2180, 100},
    {2313, 200},
    {2314, 100},
    {2315, 100},
    {2319, 100},
    {2321, 100},
    {2346, 100},
    {2370, 100},
    {2635, 100},
    {2637, 100},
    {2644, 100},
    {2725, 100},
    {2747, 100},
    {2762, 100},
    {2763, 100},
    {2764, 100},
    {2184, 100},
    {3383, 2000},
    {2604, 1500},
    {1998, 1200},
    {1999, 1000},
    {2008, 1200},
    {2009, 1000},
    {2165, 1000},
    {2166, 100},
    {2169, 100},
    {2171, 100},
    {2172, 1000},
    {2173, 100},
    {2174, 100},
    {2175, 100},
    {2181, 1000},
    {2182, 100},
    {2183, 100},
    {2605, 1000},
    {2607, 100},
    {2193, 1000},
    {2198, 1000},
    {2020, 200},
    {2021, 200},
    {1417, 200},
    {1740, 200},
    {1741, 200},
    {1742, 200},
    {1743, 200},
    {2087, 200},
    {2088, 200},
    {2094, 200},
    {2095, 200},
    {2306, 200},
    {2307, 200},
    {2323, 200},
    {2328, 200},
    {2329, 200},
    {2330, 200},
    {1416, 200},
    {1730, 200},
    {2197, 200},
    {2000, 200},
    {2609, 200},
    {2610, 200},
    {2065, 200},
    {2066, 200},
    {2067, 200},
    {2007, 200},
    {2025, 300},
    {2078, 400},
    {2089, 200},
    {2092, 200},
    {2161, 200},
    {2162, 200},
    {2163, 200},
    {2164, 200},
    {2167, 200},
    {2191, 200},
    {2199, 600},
    {2200, 300},
    {2204, 300},
    {2573, 500},
    {2574, 400},
    {2576, 300},
    {2509, 50},
    {2131, 200},
    {2708, 200},
    {2091, 400},
    {2093, 300},
    {2608, 300},
    {2063, 50},
    {2462, 100},
    {2463, 100},
    {2475, 100},
    {2482, 100},
    {2502, 100},
    {1744, 30}
};

// Eletrodomesticos
new g_obj_eletro[][] =
{
    {1429, 300},
    {1518, 400},
    {1747, 300},
    {1748, 300},
    {1749, 400},
    {1750, 300},
    {1751, 400},
    {1752, 500},
    {1781, 300},
    {1791, 400},
    {2312, 500},
    {2316, 500},
    {2317, 300},
    {2318, 400},
    {2320, 300},
    {2322, 400},
    {2595, 600},
    {2596, 400},
    {2648, 400},
    {2700, 400},
    {14772, 300},
    {1792, 600},
    {1786, 700},
    {1717, 400},
    {2224, 500},
    {2606, 800},
    {2296, 1000},
    {2297, 800},
    {2190, 1000},
    {1782, 200},
    {1783, 200},
    {1785, 200},
    {1787, 200},
    {1788, 200},
    {1790, 200},
    {2104, 500},
    {2225, 500},
    {2227, 400},
    {1718, 400},
    {1719, 600},
    {2028, 600},
    {2529, 600},
    {2530, 700},
    {2534, 700},
    {2147, 700},
    {2149, 700},
    {2421, 700},
    {1809, 600},
    {1839, 500},
    {1840, 100},
    {2099, 800},
    {2100, 800},
    {2101, 500},
    {2102, 300},
    {2103, 300},
    {2226, 300},
    {2144, 600},
    {2170, 600},
    {2417, 600},
    {2186, 800},
    {2202, 800},
    {2201, 300},
    {2192, 50},
    {2229, 300},
    {2230, 300},
    {2231, 200},
    {2232, 200},
    {2233, 200},
    {2344, 20},
    {2426, 100},
    {2718, 300},
    {1738, 200},
    {14532, 500},
    {14604, 500},
    {16377, 500},
    {14806, 1500}
};

// Sofás / Poltronas
new g_obj_couch[][] =
{
    {1761, 400},
    {1762, 200},
    {1756, 300},
    {1766, 300},
    {1767, 300},
    {1757, 300},
    {1758, 200},
    {1723, 300},
    {1724, 200},
    {1704, 300},
    {1703, 300},
    {1705, 200},
    {1702, 300},
    {1726, 300},
    {1727, 200},
    {1728, 200},
    {1712, 200},
    {1729, 100},
    {1711, 100},
    {1735, 200},
    {1708, 200},
    {1713, 300},
    {1706, 300},
    {1707, 700},
    {1709, 600},
    {1710, 500},
    {1753, 400},
    {2290, 400},
    {1754, 200},
    {2291, 200},
    {2292, 200},
    {2571, 300},
    {1760, 300},
    {1755, 200},
    {1759, 200},
    {1763, 300},
    {1764, 400},
    {1765, 200},
    {1768, 400},
    {1769, 200},
    {2295, 100},
    {2572, 200}
};

// kitchen
new g_obj_kitchen[][] =
{
    {2156,  300},
    {2157,  300},
    {2158,  300},
    {2159,  300},
    {2334,  300},
    {2335,  300},
    {2337,  600},
    {2338,  300},
    {2141,  300},
    {2339,  300},
    {2134,  300},
    {2132,  300},
    {2133,  300},
    {2341,  300},
    {2340,  300},
    {2151,  300},
    {2152,  300},
    {2153,  300},
    {2154,  300},
    {2155,  300},
    {2128,  300},
    {2129,  300},
    {2304,  300},
    {2294,  600},
    {2127,  400},
    {2305,  300},
    {2303,  600},
    {2135,  600},
    {2137,  300},
    {2138,  300},
    {2139,  300},
    {2140,  300},
    {2143,  600},
    {2145,  300},
    {2142,  300},
    {2148,  300},
    {2014,  300},
    {2015,  300},
    {2016,  300},
    {2018,  600},
    {2019,  300},
    {2022,  300},
    {1370,  50},
    {14720, 1400},
    {15036, 1400}
};

// bath
new g_obj_bath[][] =
{
    {2525, 300},
    {2528, 300},
    {2514, 300},
    {2521, 300},
    {2738, 300},
    {2515, 300},
    {2518, 300},
    {2523, 300},
    {2524, 300},
    {2739, 300},
    {2602, 300},
    {2526, 400},
    {2516, 400},
    {2519, 400},
    {2522, 400},
    {2097, 400},
    {2527, 500},
    {2517, 500},
    {2520, 500},
    {2713, 20},
    {1778, 20},
    {2741, 50},
    {2742, 100}
};

// decoration
new g_obj_deco[][] =
{
    {16780, 300},
    {16779, 300},
    {14527, 300},
    {2558, 200},
    {2559, 200},
    {2561, 200},
    {2560, 200},
    {14705, 200},
    {2613, 10},
    {2811, 50},
    {2247, 30},
    {1330, 30},
    {1265, 20},
    {2868, 200},
    {2869, 200},
    {2372, 200},
    {2399, 200},
    {2394, 200},
    {2390, 200},
    {2737, 200},
    {2332, 3000},
    {2003, 3000},
    {1829, 3000},
    {3111, 20},
    {3017, 20},
    {3031, 500},
    {1650, 30},
    {3496, 400},
    {3497, 200},
    {1481, 200},
    {1736, 1400},
    {1808, 300},
    {2002, 300},
    {2429, 20},
    {2870, 200},
    {1954, 400},
    {1957, 400},
    {1960, 50},
    {1961, 50},
    {1962, 50},
    {2901, 200},
    {2902, 200},
    {2919, 200},
    {2146, 200},
    {2360, 200},
    {2361, 200},
    {2415, 600},
    {1831, 2000},
    {2531, 600},
    {2532, 600},
    {2533, 600},
    {2452, 600},
    {1780, 800},
    {2627, 400},
    {2628, 400},
    {2629, 400},
    {2630, 400}
};

// beds
new g_obj_beds[][] =
{
    {1700, 500},
    {1701, 500},
    {1725, 400},
    {1745, 400},
    {1793, 400},
    {1794, 400},
    {1795, 400},
    {1797, 400},
    {1798, 400},
    {1799, 400},
    {1801, 400},
    {1802, 400},
    {1803, 400},
    {2090, 400},
    {2298, 400},
    {2299, 400},
    {2302, 400},
    {14861, 300},
    {14880, 300},
    {14866, 400},
    {2300, 500},
    {2301, 500},
    {2563, 700},
    {2565, 500},
    {2564, 700},
    {2566, 500},
    {2575, 500},
    {1771, 100},
    {1796, 200},
    {1800, 100},
    {1812, 100},
    {2603, 100}
};

// chairs
new g_obj_chair[][] =
{
    {1715, 70},
    {1671, 70},
    {1663, 70},
    {1714, 200},
    {1806, 70},
    {2356, 70},
    {1720, 100},
    {1811, 50},
    {2636, 50},
    {1721, 50},
    {1722, 50},
    {1716, 50},
    {1739, 500},
    {1805, 50},
    {1810, 20},
    {643,  200},
    {1432, 200},
    {1594, 200},
    {1679, 200},
    {1825, 300},
    {1968, 100},
    {1969, 100},
    {2079, 50},
    {2096, 30},
    {2120, 50},
    {2121, 30},
    {2122, 50},
    {2123, 50},
    {2124, 500},
    {2125, 50},
    {2309, 50},
    {2310, 50},
    {2350, 50},
    {2331, 50},
    {2723, 50},
    {2776, 50},
    {2777, 50},
    {2788, 50},
    {2807, 50},
    {2799, 200},
    {2802, 200},
    {1645, 50},
    {1646, 50},
    {1647, 50}
};

// plants
new g_obj_plants[][] =
{
	{625, 225},		{626, 235},		{627, 250},		{628, 250},		{630, 180},
	{631, 190},		{632, 250},		{633, 200},		{638, 350},		{644, 280},
	{646, 350},		{948, 100},		{2194, 100},	{2195, 250},	{2253, 300},
	{2241, 100},	{2811, 120},	{2810, 350},	{2811, 500}
};

// doors
new g_obj_doors[][] =
{
    {1502, 130}, {1491, 200}, {1506, 100}
};


// luzes
new g_obj_light[][] =
{
    {1734, 30},
    {1893, 30},
    {2026, 30},
    {2073, 30},
    {2074, 10},
    {2075, 30},
    {2076, 30},
    {1731, 30},
    {2023, 30},
    {2069, 30},
    {2071, 30},
    {2072, 30},
    {2108, 30},
    {2239, 30},
    {2070, 20},
    {2077, 20},
    {2105, 20},
    {2106, 20},
    {2107, 20},
    {2196, 20},
    {2238, 30}
};

// quadros
new g_obj_frames[][] =
{
    {2254, 20},
    {2255, 69},
    {2256, 20},
    {2257, 40},
    {2258, 20},
    {2289, 20},
    {2259, 20},
    {2260, 20},
    {2261, 20},
    {2276, 20},
    {2262, 20},
    {2263, 20},
    {2264, 20},
    {2265, 20},
    {2266, 20},
    {2267, 20},
    {2269, 20},
    {2270, 20},
    {2271, 20},
    {2272, 20},
    {2273, 20},
    {2274, 20},
    {2275, 20},
    {2277, 20},
    {2268, 20},
    {2278, 20},
    {2279, 20},
    {2280, 20},
    {2281, 20},
    {2282, 20},
    {2283, 20},
    {2284, 20},
    {2285, 10},
    {2286, 20},
    {2287, 20},
    {2288, 20},
    {3962, 40},
    {2828, 20}
};

// vivï¿½ncia
new g_obj_life[][] =
{
    {2865, 20},
    {2813, 20},
    {2816, 20},
    {2824, 20},
    {2826, 20},
    {2827, 20},
    {2852, 20},
    {2853, 20},
    {2854, 20},
    {2059, 20},
    {2855, 20},
    {2862, 20},
    {2864, 20},
    {2822, 20},
    {2829, 20},
    {2830, 20},
    {2831, 20},
    {2832, 20},
    {2848, 20},
    {2849, 20},
    {2850, 20},
    {2851, 20},
    {2812, 20},
    {2863, 20},
    {1670, 200},
    {1665, 10},
    {1486, 10},
    {1544, 10},
    {1950, 10},
    {1951, 10},
    {1664, 10},
    {1520, 10},
    {2601, 10},
    {1666, 10},
    {2647, 10},
    {2840, 10},
    {2671, 10},
    {2860, 10},
    {2866, 10},
    {2673, 10},
    {2674, 10},
    {2670, 10},
    {2821, 10},
    {2819, 10},
    {2846, 10},
    {2844, 10},
    {2843, 10},
    {2845, 10},
    {14863, 10},
    {14520, 10}
};

// Pages
enum
{
	NEXT_PAGE,
	PREVIOUS_PAGE
}

// Player info
new gPCurrentCategory[MAX_PLAYERS];
new gPCurrentPage[MAX_PLAYERS];
new PlayerText:gPSelectedObjTD[MAX_PLAYERS] = {PlayerText:INVALID_TEXT_DRAW, ... };
new gPCurrentObjModel[MAX_PLAYERS];
new gPCurrentObjPrice[MAX_PLAYERS];
new gPSelectedObjModel[MAX_PLAYERS][18];
new gPSelectedObjPrice[MAX_PLAYERS][18];
new gPMaxPages[MAX_PLAYERS];
new bool:gPIsCTDVisible[MAX_PLAYERS];
new bool:gPIsSTDVisible[MAX_PLAYERS];

// Textdraw Ids
new PlayerText:gptCategory[MAX_PLAYERS][13];
new PlayerText:gptSelection[MAX_PLAYERS][17];
new PlayerText:MV_gptObjSelect[MAX_PLAYERS][18];

forward OnPlayerSelectCategory(playerid, category);
forward OnPlayerBuyFurnitureObject(playerid, modelid, price);

//------------------------------------------------------------------------------

MV_ShowPlayerCategory(playerid, category)
{
    if(category < 0 || category > (sizeof(gCategoryPreview)-1)) {
        PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
        return 0;
    }

    gPCurrentCategory[playerid] = category;
    if(gPIsCTDVisible[playerid])
    {
		PlayerPlaySound(playerid, 1083, 0.0, 0.0, 0.0);
        PlayerTextDrawSetString(playerid, gptCategory[playerid][7], gCategoryName[category]);
        PlayerTextDrawSetString(playerid, gptCategory[playerid][8], convert_encoding(gCategoryDesc[category]));
        PlayerTextDrawSetPreviewModel(playerid, gptCategory[playerid][6], gCategoryPreview[category]);
        PlayerTextDrawShow(playerid, gptCategory[playerid][6]);
        return 1;
    }

    gPIsCTDVisible[playerid] = true;
	PlayerPlaySound(playerid, 1083, 0.0, 0.0, 0.0);

    gptCategory[playerid][0] = CreatePlayerTextDraw(playerid, 256.000000, 134.000000, "bg principal");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][0], 0.000000, 24.371004);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][0], 394.909881, 0.000000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][0], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][0], -1);
    PlayerTextDrawUseBox(playerid, gptCategory[playerid][0], true);
    PlayerTextDrawBoxColour(playerid, gptCategory[playerid][0], 40);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][0], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][0], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][0], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][0], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][0], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][0], false);

    gptCategory[playerid][1] = CreatePlayerTextDraw(playerid, 256.799987, 135.400024, "bg do titulo");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][1], 0.000000, 0.955000);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][1], 393.739105, 0.000000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][1], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][1], -1);
    PlayerTextDrawUseBox(playerid, gptCategory[playerid][1], true);
    PlayerTextDrawBoxColour(playerid, gptCategory[playerid][1], 30);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][1], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][1], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][1], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][1], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][1], false);

    gptCategory[playerid][2] = CreatePlayerTextDraw(playerid, 254.500030, 133.800048, "");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][2], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][2], 11.666663, 11.599974);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][2], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][2], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][2], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][2], 0);
    PlayerTextDrawFont(playerid, gptCategory[playerid][2], TEXT_DRAW_FONT_MODEL_PREVIEW);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][2], false);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][2], false);
    PlayerTextDrawSetPreviewModel(playerid, gptCategory[playerid][2], 1208);
    PlayerTextDrawSetPreviewRot(playerid, gptCategory[playerid][2], 0.000000, 0.000000, 0.000000, 1.000000);

    gptCategory[playerid][3] = CreatePlayerTextDraw(playerid, 265.900054, 135.500030, "MOBILIA - CATEGORIAS");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][3], 0.164998, 0.857481);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][3], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][3], -1);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][3], true);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][3], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][3], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][3], TEXT_DRAW_FONT_3);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][3], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][3], true);

    gptCategory[playerid][4] = CreatePlayerTextDraw(playerid, 388.399963, 134.000000, "box");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][4], 0.000000, -1.274970);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][4], 394.958435, 0.000000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][4], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][4], -1);
    PlayerTextDrawUseBox(playerid, gptCategory[playerid][4], true);
    PlayerTextDrawBoxColour(playerid, gptCategory[playerid][4], 40);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][4], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][4], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][4], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][4], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][4], false);

    gptCategory[playerid][5] = CreatePlayerTextDraw(playerid, 389.000000, 122.599990, "X");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][5], 0.202000, 1.178073);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][5], 399.000000, 10.00000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][5], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][5], -16776961);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][5], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][5], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][5], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][5], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][5], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][5], false);
    PlayerTextDrawSetSelectable(playerid, gptCategory[playerid][5], true);

    gptCategory[playerid][6] = CreatePlayerTextDraw(playerid, 255.599914, 146.699920, "");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][6], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][6], 139.450271, 167.550430);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][6], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][6], -1);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][6], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][6], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][6], 72);
    PlayerTextDrawFont(playerid, gptCategory[playerid][6], TEXT_DRAW_FONT_MODEL_PREVIEW);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][6], false);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][6], false);
    PlayerTextDrawSetPreviewModel(playerid, gptCategory[playerid][6], gCategoryPreview[category]);
    PlayerTextDrawSetPreviewRot(playerid, gptCategory[playerid][6], 0.000000, 0.000000, 180.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid, gptCategory[playerid][6], true);

    gptCategory[playerid][7] = CreatePlayerTextDraw(playerid, 256.200073, 313.300018, gCategoryName[category]);
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][7], 0.272332, 1.405037);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][7], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][7], -1);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][7], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][7], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][7], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][7], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][7], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][7], false);

    gptCategory[playerid][8] = CreatePlayerTextDraw(playerid, 256.666656, 330.00000, convert_encoding(gCategoryDesc[category]));
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][8], 0.153332, 0.716444);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][8], 398.8479, 0.00000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][8], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][8], -2139062017);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][8], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][8], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][8], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][8], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][8], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][8], false);

    gptCategory[playerid][9] = CreatePlayerTextDraw(playerid, 255.700042, 220.000732, "box");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][9], 0.000000, 2.912667);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][9], 222.639709, 0.000000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][9], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][9], -1);
    PlayerTextDrawUseBox(playerid, gptCategory[playerid][9], true);
    PlayerTextDrawBoxColour(playerid, gptCategory[playerid][9], 41);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][9], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][9], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][9], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][9], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][9], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][9], false);

    gptCategory[playerid][10] = CreatePlayerTextDraw(playerid, 428.400390, 220.000122, "box");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][10], 0.000000, 2.912667);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][10], 394.973968, 0.000000);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][10], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][10], -1);
    PlayerTextDrawUseBox(playerid, gptCategory[playerid][10], true);
    PlayerTextDrawBoxColour(playerid, gptCategory[playerid][10], 41);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][10], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][10], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][10], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][10], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][10], true);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][10], false);

    gptCategory[playerid][11] = CreatePlayerTextDraw(playerid, 231.499969, 223.599853, "ld_beat:left");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][11], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][11], 14.333332, 20.725915);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][11], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][11], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][11], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][11], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][11], false);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][11], false);
    PlayerTextDrawSetSelectable(playerid, gptCategory[playerid][11], true);

    gptCategory[playerid][12] = CreatePlayerTextDraw(playerid, 405.199829, 223.600097, "ld_beat:right");
    PlayerTextDrawLetterSize(playerid, gptCategory[playerid][12], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptCategory[playerid][12], 14.333332, 20.725915);
    PlayerTextDrawAlignment(playerid, gptCategory[playerid][12], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptCategory[playerid][12], -1);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][12], false);
    PlayerTextDrawSetOutline(playerid, gptCategory[playerid][12], 0);
    PlayerTextDrawBackgroundColour(playerid, gptCategory[playerid][12], 255);
    PlayerTextDrawFont(playerid, gptCategory[playerid][12], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, gptCategory[playerid][12], false);
    PlayerTextDrawSetShadow(playerid, gptCategory[playerid][12], false);
    PlayerTextDrawSetSelectable(playerid, gptCategory[playerid][12], true);

    for (new i = 0; i < 13; i++)
        PlayerTextDrawShow(playerid, gptCategory[playerid][i]);

    SelectTextDraw(playerid, 0x97d53fff);
    return 1;
}

//------------------------------------------------------------------------------

MV_HidePlayerCategory(playerid)
{
    if(!gPIsCTDVisible[playerid])
        return 0;

    for (new i = 0; i < 13; i++)
        PlayerTextDrawDestroy(playerid, gptCategory[playerid][i]);

    gPIsCTDVisible[playerid] = false;
    return 1;
}

//------------------------------------------------------------------------------

PlayerText:MV_CreateSelectionObject(playerid, column, modelid)
{
	if(column < 0 || column > 17)
		return PlayerText:0;

	new row = 0;
	if(column >= 0 && column <= 5)
		row = 0;
	else if(column >= 6 && column <= 11) {
		row = 1;
		column -= 6;
	}
	else if(column >= 12 && column <= 17) {
		row = 2;
		column -= 12;
	}

	new PlayerText:playertextid;
	playertextid = CreatePlayerTextDraw(playerid, 156.599853 + (SELECTION_BASE_X * column), 115.884925 + (SELECTION_BASE_Y * row), "");
	PlayerTextDrawLetterSize(playerid, playertextid, 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, playertextid, 56.666645, 69.259269);
	PlayerTextDrawAlignment(playerid, playertextid, TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, playertextid, -1);
	PlayerTextDrawSetShadow(playerid, playertextid, false);
	PlayerTextDrawSetOutline(playerid, playertextid, 0);
	PlayerTextDrawBackgroundColour(playerid, playertextid, 65);
	PlayerTextDrawFont(playerid, playertextid, TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetProportional(playerid, playertextid, false);
	PlayerTextDrawSetShadow(playerid, playertextid, false);
	PlayerTextDrawSetSelectable(playerid, playertextid, true);
	PlayerTextDrawSetPreviewModel(playerid, playertextid, modelid);
	PlayerTextDrawSetPreviewRot(playerid, playertextid, 0.000000, 0.000000, 140.000000, 1.000000);
	PlayerTextDrawShow(playerid, playertextid);
	return playertextid;
}

//------------------------------------------------------------------------------

MV_ShowPlayerSelection(playerid, category)
{
    if(category < 0 || category > (sizeof(gCategoryPreview)-1)) {
        PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
        return 0;
    }

    gPIsSTDVisible[playerid] = true;
    gPCurrentCategory[playerid] = category;
    gPCurrentPage[playerid] = 1;
    gPMaxPages[playerid] = 0;

	PlayerPlaySound(playerid, 1083, 0.0, 0.0, 0.0);

    gptSelection[playerid][0] = CreatePlayerTextDraw(playerid, 157.000000, 100.000000, "box");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][0], 0.000000, 26.933334);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][0], 500.893981, 0.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][0], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][0], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][0], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][0], 41);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][0], 39);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][0], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][0], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][0], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][0], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][0], 39);

    gptSelection[playerid][1] = CreatePlayerTextDraw(playerid, 157.999923, 101.444442, "box");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][1], 0.000000, 1.296332);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][1], 499.818695, 0.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][1], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][1], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][1], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][1], 32);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][1], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][1], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][1], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][1], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][1], false);

    gptSelection[playerid][2] = CreatePlayerTextDraw(playerid, 153.333358, 97.755546, "");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][2], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][2], 17.666643, 21.140768);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][2], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][2], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][2], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][2], 0);
    PlayerTextDrawFont(playerid, gptSelection[playerid][2], TEXT_DRAW_FONT_MODEL_PREVIEW);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][2], false);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][2], false);
    PlayerTextDrawSetPreviewModel(playerid, gptSelection[playerid][2], 2596);
    PlayerTextDrawSetPreviewRot(playerid, gptSelection[playerid][2], 0.000000, 0.000000, 180.000000, 1.000000);

	new sCategory[32];
	format(sCategory, sizeof(sCategory), "Categoria: %s", gCategoryName[category]);
    gptSelection[playerid][3] = CreatePlayerTextDraw(playerid, 170.299896, 102.103713, sCategory);
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][3], 0.172666, 1.006814);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][3], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][3], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][3], true);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][3], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][3], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][3], TEXT_DRAW_FONT_3);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][3], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][3], true);

    gptSelection[playerid][4] = CreatePlayerTextDraw(playerid, 329.499511, 330.592590, "1/?");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][4], 0.174999, 0.928000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][4], TEXT_DRAW_ALIGN_CENTRE);
    PlayerTextDrawColour(playerid, gptSelection[playerid][4], -2139062017);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][4], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][4], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][4], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][4], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][4], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][4], false);

    gptSelection[playerid][5] = CreatePlayerTextDraw(playerid, 344.666564, 329.900024, "ld_beat:right");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][5], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][5], 7.946673, 10.727520);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][5], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][5], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][5], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][5], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][5], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][5], false);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][5], false);
    PlayerTextDrawSetSelectable(playerid, gptSelection[playerid][5], true);

    gptSelection[playerid][6] = CreatePlayerTextDraw(playerid, 306.597595, 329.985229, "ld_beat:left");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][6], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][6], 7.946673, 10.727520);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][6], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][6], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][6], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][6], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][6], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][6], false);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][6], false);
    PlayerTextDrawSetSelectable(playerid, gptSelection[playerid][6], true);

    gptSelection[playerid][7] = CreatePlayerTextDraw(playerid, 446.300170, 329.392669, "botao comprar");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][7], 0.000000, 1.275001);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][7], 499.416412, 16.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][7], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][7], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][7], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][7], 8388863);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][7], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][7], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][7], 16777215);
    PlayerTextDrawFont(playerid, gptSelection[playerid][7], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][7], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][7], false);
    PlayerTextDrawSetSelectable(playerid, gptSelection[playerid][7], true);

    gptSelection[playerid][8] = CreatePlayerTextDraw(playerid, 446.300170, 329.392669, "efeito botao comprar");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][8], 0.000000, 0.508334);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][8], 499.123077, 0.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][8], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][8], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][8], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][8], -226);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][8], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][8], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][8], 16777215);
    PlayerTextDrawFont(playerid, gptSelection[playerid][8], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][8], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][8], false);

    gptSelection[playerid][9] = CreatePlayerTextDraw(playerid, 157.833419, 329.963085, "botao voltar categorias");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][9], 0.000000, 1.300002);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][9], 240.810424, 16.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][9], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][9], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][9], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][9], 16777030);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][9], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][9], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][9], 16777215);
    PlayerTextDrawFont(playerid, gptSelection[playerid][9], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][9], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][9], false);
    PlayerTextDrawSetSelectable(playerid, gptSelection[playerid][9], true);

    gptSelection[playerid][10] = CreatePlayerTextDraw(playerid, 157.833419, 329.663085, "efeito botao ver");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][10], 0.000000, 0.503002);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][10], 211.880401, 0.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][10], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][10], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][10], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][10], -225);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][10], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][10], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][10], 16777215);
    PlayerTextDrawFont(playerid, gptSelection[playerid][10], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][10], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][10], false);

    gptSelection[playerid][11] = CreatePlayerTextDraw(playerid, 166.100097, 330.081506, "Ver categorias");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][11], 0.106666, 0.704963);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][11], 176.106666, 10.704963);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][11], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][11], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][11], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][11], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][11], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][11], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][11], false);

    gptSelection[playerid][12] = CreatePlayerTextDraw(playerid, 458.633178, 335.348571, "R$0");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][12], 0.132666, 0.728889);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][12], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][12], -1061109505);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][12], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][12], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][12], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][12], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][12], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][12], false);

    gptSelection[playerid][13] = CreatePlayerTextDraw(playerid, 494.066680, 87.455574, "box");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][13], 0.000000, 1.033334);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][13], 500.733306, 0.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][13], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][13], -1);
    PlayerTextDrawUseBox(playerid, gptSelection[playerid][13], true);
    PlayerTextDrawBoxColour(playerid, gptSelection[playerid][13], 44);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][13], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][13], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][13], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][13], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][13], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][13], false);

    gptSelection[playerid][14] = CreatePlayerTextDraw(playerid, 458.833190, 328.948181, "Comprar");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][14], 0.132666, 0.728889);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][14], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][14], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][14], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][14], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][14], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][14], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][14], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][14], false);

    gptSelection[playerid][15] = CreatePlayerTextDraw(playerid, 443.466613, 328.333343, "");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][15], 0.000000, 0.000000);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][15], 16.000003, 13.674081);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][15], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][15], -1);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][15], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][15], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][15], 0);
    PlayerTextDrawFont(playerid, gptSelection[playerid][15], TEXT_DRAW_FONT_MODEL_PREVIEW);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][15], false);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][15], false);
    PlayerTextDrawSetPreviewModel(playerid, gptSelection[playerid][15], 1274);
    PlayerTextDrawSetPreviewRot(playerid, gptSelection[playerid][15], 0.000000, 0.000000, 180.000000, 1.000000);

    gptSelection[playerid][16] = CreatePlayerTextDraw(playerid, 494.666656, 87.540718, "X");
    PlayerTextDrawLetterSize(playerid, gptSelection[playerid][16], 0.249666, 0.911407);
    PlayerTextDrawTextSize(playerid, gptSelection[playerid][16], 504.666656, 10.000000);
    PlayerTextDrawAlignment(playerid, gptSelection[playerid][16], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, gptSelection[playerid][16], -16776961);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][16], false);
    PlayerTextDrawSetOutline(playerid, gptSelection[playerid][16], 0);
    PlayerTextDrawBackgroundColour(playerid, gptSelection[playerid][16], 255);
    PlayerTextDrawFont(playerid, gptSelection[playerid][16], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, gptSelection[playerid][16], true);
    PlayerTextDrawSetShadow(playerid, gptSelection[playerid][16], false);
    PlayerTextDrawSetSelectable(playerid, gptSelection[playerid][16], true);

	for (new i = 0; i < sizeof(gptSelection[]); i++)
		PlayerTextDrawShow(playerid, gptSelection[playerid][i]);

	for (new i = 0; i < sizeof(MV_gptObjSelect[]); i++)
		MV_gptObjSelect[playerid][i] = PlayerText:INVALID_TEXT_DRAW;

	switch(category)
	{
		case CATEGORY_TABLES:
		{
			for(new i = 0; i < sizeof(g_obj_tables); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_tables[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_tables[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_tables[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_tables)) / 18.0, floatround_ceil);
		}
		case CATEGORY_ELETRO:
		{
			for(new i = 0; i < sizeof(g_obj_eletro); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_eletro[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_eletro[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_eletro[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_eletro)) / 18.0, floatround_ceil);
		}
		case CATEGORY_COUCH:
		{
			for(new i = 0; i < sizeof(g_obj_couch); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_couch[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_couch[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_couch[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_couch)) / 18.0, floatround_ceil);
		}
		case CATEGORY_KITCHEN:
		{
			for(new i = 0; i < sizeof(g_obj_kitchen); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_kitchen[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_kitchen[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_kitchen[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_kitchen)) / 18.0, floatround_ceil);
		}
		case CATEGORY_BATH:
		{
			for(new i = 0; i < sizeof(g_obj_bath); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_bath[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_bath[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_bath[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_bath)) / 18.0, floatround_ceil);
		}
		case CATEGORY_DECO:
		{
			for(new i = 0; i < sizeof(g_obj_deco); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_deco[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_deco[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_deco[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_deco)) / 18.0, floatround_ceil);
		}
		case CATEGORY_BEDS:
		{
			for(new i = 0; i < sizeof(g_obj_beds); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_beds[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_beds[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_beds[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_beds)) / 18.0, floatround_ceil);
		}
		case CATEGORY_CHAIR:
		{
			for(new i = 0; i < sizeof(g_obj_chair); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_chair[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_chair[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_chair[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_chair)) / 18.0, floatround_ceil);
		}
		case CATEGORY_PLANTS:
		{
			for(new i = 0; i < sizeof(g_obj_plants); i++)
			{
				if(i < 18)
				{
					MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_plants[i][0]);
					gPSelectedObjModel[playerid][i] = g_obj_plants[i][0];
					gPSelectedObjPrice[playerid][i] = g_obj_plants[i][1];
				}
			}
			gPMaxPages[playerid] = floatround(float(sizeof(g_obj_plants)) / 18.0, floatround_ceil);
		}
        case CATEGORY_DOORS:
        {
            for(new i = 0; i < sizeof(g_obj_doors); i++)
            {
                if(i < 18)
                {
                    MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_doors[i][0]);
                    gPSelectedObjModel[playerid][i] = g_obj_doors[i][0];
                    gPSelectedObjPrice[playerid][i] = g_obj_doors[i][1];
                }
            }
            gPMaxPages[playerid] = floatround(float(sizeof(g_obj_doors)) / 18.0, floatround_ceil);
        }
        case CATEGORY_LIGHT:
        {
            for(new i = 0; i < sizeof(g_obj_light); i++)
            {
                if(i < 18)
                {
                    MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_light[i][0]);
                    gPSelectedObjModel[playerid][i] = g_obj_light[i][0];
                    gPSelectedObjPrice[playerid][i] = g_obj_light[i][1];
                }
            }
            gPMaxPages[playerid] = floatround(float(sizeof(g_obj_light)) / 18.0, floatround_ceil);
        }
        case CATEGORY_FRAMES:
        {
            for(new i = 0; i < sizeof(g_obj_frames); i++)
            {
                if(i < 18)
                {
                    MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_frames[i][0]);
                    gPSelectedObjModel[playerid][i] = g_obj_frames[i][0];
                    gPSelectedObjPrice[playerid][i] = g_obj_frames[i][1];
                }
            }
            gPMaxPages[playerid] = floatround(float(sizeof(g_obj_frames)) / 18.0, floatround_ceil);
        }
        case CATEGORY_LIFE:
        {
            for(new i = 0; i < sizeof(g_obj_life); i++)
            {
                if(i < 18)
                {
                    MV_gptObjSelect[playerid][i] = MV_CreateSelectionObject(playerid, i, g_obj_life[i][0]);
                    gPSelectedObjModel[playerid][i] = g_obj_life[i][0];
                    gPSelectedObjPrice[playerid][i] = g_obj_life[i][1];
                }
            }
            gPMaxPages[playerid] = floatround(float(sizeof(g_obj_life)) / 18.0, floatround_ceil);
        }
	}

	new sPageStr[18];
	format(sPageStr, sizeof(sPageStr), "%i / %i",gPCurrentPage[playerid], gPMaxPages[playerid]);
	PlayerTextDrawSetString(playerid, gptSelection[playerid][4], sPageStr);

	SelectTextDraw(playerid, 0x97d53fff);
    return 1;
}

//------------------------------------------------------------------------------

MV_HidePlayerSelection(playerid)
{
    if(!gPIsSTDVisible[playerid])
        return 0;

    for (new i = 0; i < sizeof(gptSelection[]); i++)
        PlayerTextDrawDestroy(playerid, gptSelection[playerid][i]);

	for (new i = 0; i < sizeof(MV_gptObjSelect[]); i++)
		if(MV_gptObjSelect[playerid][i] != PlayerText:INVALID_TEXT_DRAW)
			PlayerTextDrawDestroy(playerid, MV_gptObjSelect[playerid][i]);

    gPIsSTDVisible[playerid] = false;
	gPSelectedObjTD[playerid] = PlayerText:INVALID_TEXT_DRAW;
    return 1;
}

//------------------------------------------------------------------------------

MV_DrawSelectionPage(playerid, page)
{
	if(page == NEXT_PAGE)
		gPCurrentPage[playerid]++;
	else
		gPCurrentPage[playerid]--;

	new sPageStr[18];
	format(sPageStr, sizeof(sPageStr), "%i / %i",gPCurrentPage[playerid], gPMaxPages[playerid]);
	PlayerTextDrawSetString(playerid, gptSelection[playerid][4], sPageStr);

	switch(gPCurrentCategory[playerid])
	{
		case CATEGORY_TABLES:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_tables); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_tables[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_tables[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_tables[i][1];
				}
				else
					break;
				j++;
			}
		}
		case CATEGORY_ELETRO:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_eletro); i++)
			{
                if(j < 18)
                {
                    MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_eletro[i][0]);
                    gPSelectedObjModel[playerid][j] = g_obj_eletro[i][0];
                    gPSelectedObjPrice[playerid][j] = g_obj_eletro[i][1];
                }
                else
                    break;
                j++;
            }
		}
	    case CATEGORY_COUCH:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_couch); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_couch[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_couch[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_couch[i][1];
				}
				else
					break;
				j++;
			}
		}
		case CATEGORY_KITCHEN:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_kitchen); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_kitchen[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_kitchen[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_kitchen[i][1];
				}
				else
					break;
				j++;
			}
		}
		case CATEGORY_BATH:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_bath); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_bath[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_bath[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_bath[i][1];
				}
				else
					break;
				j++;
			}
		}
		case CATEGORY_DECO:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_deco); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_deco[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_deco[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_deco[i][1];
				}
				else
					break;
				j++;
			}
		}
		case CATEGORY_BEDS:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_beds); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_beds[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_beds[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_beds[i][1];
				}
				else
					break;
				j++;
			}
		}
		case CATEGORY_CHAIR:
        {
            new j = 0;
            for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_chair); i++)
            {
                if(j < 18)
                {
                    MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_chair[i][0]);
                    gPSelectedObjModel[playerid][j] = g_obj_chair[i][0];
                    gPSelectedObjPrice[playerid][j] = g_obj_chair[i][1];
                }
                else
                    break;
                j++;
            }
        }
		case CATEGORY_PLANTS:
		{
			new j = 0;
			for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_plants); i++)
			{
				if(j < 18)
				{
					MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_plants[i][0]);
					gPSelectedObjModel[playerid][j] = g_obj_plants[i][0];
					gPSelectedObjPrice[playerid][j] = g_obj_plants[i][1];
				}
				else
					break;
				j++;
			}
		}
        case CATEGORY_DOORS:
        {
            new j = 0;
            for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_doors); i++)
            {
                if(j < 18)
                {
                    MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_doors[i][0]);
                    gPSelectedObjModel[playerid][j] = g_obj_doors[i][0];
                    gPSelectedObjPrice[playerid][j] = g_obj_doors[i][1];
                }
                else
                    break;
                j++;
            }
        }
        case CATEGORY_LIGHT:
        {
            new j = 0;
            for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_light); i++)
            {
                if(j < 18)
                {
                    MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_light[i][0]);
                    gPSelectedObjModel[playerid][j] = g_obj_light[i][0];
                    gPSelectedObjPrice[playerid][j] = g_obj_light[i][1];
                }
                else
                    break;
                j++;
            }
        }
        case CATEGORY_FRAMES:
        {
            new j = 0;
            for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_frames); i++)
            {
                if(j < 18)
                {
                    MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_frames[i][0]);
                    gPSelectedObjModel[playerid][j] = g_obj_frames[i][0];
                    gPSelectedObjPrice[playerid][j] = g_obj_frames[i][1];
                }
                else
                    break;
                j++;
            }
        }
        case CATEGORY_LIFE:
        {
            new j = 0;
            for(new i = ((gPCurrentPage[playerid]-1) * 18); i < sizeof(g_obj_life); i++)
            {
                if(j < 18)
                {
                    MV_gptObjSelect[playerid][j] = MV_CreateSelectionObject(playerid, j, g_obj_life[i][0]);
                    gPSelectedObjModel[playerid][j] = g_obj_life[i][0];
                    gPSelectedObjPrice[playerid][j] = g_obj_life[i][1];
                }
                else
                    break;
                j++;
            }
        }
	}
	return 1;
}

//------------------------------------------------------------------------------

public OnPlayerSelectCategory(playerid, category)
{
    MV_HidePlayerCategory(playerid);
    MV_ShowPlayerSelection(playerid, category);
    return 1;
}
