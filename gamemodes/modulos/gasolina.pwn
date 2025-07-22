new
	Vehicle_gsDistanceTimer[MAX_VEHICLES],

	Float: Vehicle_gsPositionX[MAX_VEHICLES],
	Float: Vehicle_gsPositionY[MAX_VEHICLES],
	Float: Vehicle_gsPositionZ[MAX_VEHICLES];

enum VEHICLE_UNIT:__VEHICLE_UNIT
{
    VEHICLE_UNIT_METRIC,
    VEHICLE_UNIT_IMPERIAL
}

enum DRIVE_TYPE:__DRIVE_TYPE
{
    DRIVE_INVALID = 0,
    DRIVE_4WD = 1,
    DRIVE_FWD = 2,
    DRIVE_RWD
}

enum ENGINE_TYPE:__ENGINE_TYPE
{
    ENGINE_INVALID = 0,
    ENGINE_PETROL = 1,
    ENGINE_DIESEL = 2,
    ENGINE_ELECTRIC
}

static enum e_VEHICLE_INFO
{
	E_VEHICLE_WINDOWS_NUMBER,                                                   // Números de janelas
	Float:E_VEHICLE_MASS,                                                       // Massa do veículoo
	DRIVE_TYPE:E_VEHICLE_DRIVE_TYPE,                                            // Tipo do veículoo, 4x4 e etc
	ENGINE_TYPE:E_VEHICLE_ENGINE_TYPE,                                          // Tipo de inguinição
    E_VEHICLE_LIGHTS_NUMBER 													// Os traseiros sï¿½o considerados como um, enquanto os dianteiros sï¿½o separados, as bicicletas tï¿½m 2 luzes e os veículoos de 4 luzes tï¿½m 3
};

static const Vehicle_Info[212][e_VEHICLE_INFO] =
{
    {4, 1700.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 1300.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 3800.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {4, 1200.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {1, 20000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 6500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {4, 2200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1000.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1400.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 2600.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 3500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 2600.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 15000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {4, 2000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1450.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1850.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 1200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {1, 10000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 4000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 7000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1400.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 2200.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 25000.0, DRIVE_4WD, ENGINE_DIESEL, 0},
    {2, 10500.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 1400.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 3800.0, DRIVE_RWD, ENGINE_DIESEL, 1},
    {2, 1400.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {0, 9500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {4, 1750.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 2000.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {0, 100.0, DRIVE_4WD, ENGINE_ELECTRIC, 0},
    {2, 2500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 8000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 5000.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {4, 1650.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {0, 2200.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 3000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {0, 350.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {0, 1900.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 3800.0, DRIVE_RWD, ENGINE_DIESEL, 1},
    {2, 1400.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {0, 2200.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {0, 5000.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {0, 2200.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 8500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 4500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 1000.0, DRIVE_4WD, ENGINE_ELECTRIC, 3},
    {4, 2000.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1900.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 5000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {0, 500.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {0, 350.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {0, 800.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {0, 100.0, DRIVE_FWD, ENGINE_PETROL, 0},
    {0, 100.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1900.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 500.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {2, 2500.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {4, 2500.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {0, 400.0, DRIVE_4WD, ENGINE_PETROL, 2},
    {0, 1200.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {0, 800.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 1950.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {1, 5000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 1400.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1850.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {4, 1500.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1400.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {0, 100.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {4, 1900.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {3, 1900.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 5000.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {0, 1000.0, DRIVE_RWD, ENGINE_ELECTRIC, 3},
    {0, 10000.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {4, 5000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 3500.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 2500.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {4, 3500.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 3000.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 2000.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 1000.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {4, 4500.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 3500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1300.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {0, 100.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 2100.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 2500.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 1400.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 2200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {3, 3500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 100.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {0, 100.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 10000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {1, 5000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {1, 5000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 3800.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 5000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {4, 1400.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1400.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 15000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {1, 9000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {0, 500.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {0, 400.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {0, 500.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 3500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 4000.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {4, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 1000.0, DRIVE_FWD, ENGINE_ELECTRIC, 3},
    {0, 2000.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {1, 8500.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1950.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 1900.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {4, 1800.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {2, 1200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 6500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 20000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {4, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 2600.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 25000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 3000.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 5000.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 5000.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 1400.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {4, 1400.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {4, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 10000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {0, 100.0, DRIVE_4WD, ENGINE_ELECTRIC, 0},
    {2, 1400.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {4, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 1000.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 0},
    {0, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 0},
    {0, 300.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {0, 800.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {2, 10000.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1700.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 60000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {4, 2500.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {4, 2200.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 500.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {3, 1900.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 3800.0, DRIVE_RWD, ENGINE_DIESEL, 0},
    {4, 1800.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {0, 800.0, DRIVE_RWD, ENGINE_PETROL, 2},
    {2, 1400.0, DRIVE_4WD, ENGINE_PETROL, 3},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1400.0, DRIVE_FWD, ENGINE_PETROL, 3},
    {0, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 0},
    {0, 3800.0, DRIVE_RWD, ENGINE_DIESEL, 1},
    {0, 40000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {2, 5000.0, DRIVE_4WD, ENGINE_PETROL, 0},
    {0, 100.0, DRIVE_4WD, ENGINE_ELECTRIC, 0},
    {0, 2200.0, DRIVE_RWD, ENGINE_PETROL, 0},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 2500.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 1600.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 5000.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {2, 1500.0, DRIVE_RWD, ENGINE_PETROL, 3},
    {4, 1600.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {2, 1700.0, DRIVE_4WD, ENGINE_DIESEL, 3},
    {0, 1000.0, DRIVE_RWD, ENGINE_ELECTRIC, 1},
    {0, 1000.0, DRIVE_RWD, ENGINE_ELECTRIC, 1},
    {0, 1000.0, DRIVE_RWD, ENGINE_ELECTRIC, 0},
    {2, 5500.0, DRIVE_RWD, ENGINE_DIESEL, 3},
    {0, 400.0, DRIVE_RWD, ENGINE_ELECTRIC, 0},
    {0, 1000.0, DRIVE_RWD, ENGINE_ELECTRIC, 1}
};

// Params ----------------------------------------------------------------------

static enum PARAMS
{
    VEHICLE_PARAMS:PARAMS_ENGINE,
    VEHICLE_PARAMS:PARAMS_LIGHTS,
    VEHICLE_PARAMS:PARAMS_ALARM,
    VEHICLE_PARAMS:PARAMS_DOORS,
    VEHICLE_PARAMS:PARAMS_BONNET,
    VEHICLE_PARAMS:PARAMS_BOOT,
    VEHICLE_PARAMS:PARAMS_OBJECTIVE
}

static
    VEHICLE_PARAMS:Vehicle_gsParams[MAX_VEHICLES][PARAMS];

// Engine ----------------------------------------------------------------------

forward Float:Vehicle_GetFuelLevel(vehicleid, VEHICLE_UNIT:unit);

/*

Obtï¿½m o estado do mecanismo.

vehicleid: veículoo do qual obtemos o estado do motor.

Retorna: Retorna VEHICLE_PARAMS_ON se o motor estiver ligado, caso contrï¿½rio VEHICLE_PARAMS_OFF incluindo veículoo invï¿½lido.

*/

stock VEHICLE_PARAMS:Vehicle_GetEngineState(vehicleid)
{
    return Vehicle_gsParams[vehicleid][PARAMS_ENGINE];
}

/*

Define o estado do motor.

vehicleid: veículoo ou grupo de veículoos para o qual definimos o estado do motor.
engine_state: Estado do motor a definir.

Retorna: valores SetVehicleParamsEx.

*/

stock bool:Vehicle_SetEngineState(vehicleid, VEHICLE_PARAMS:engine_state)
{
    if(!IsValidVehicle(vehicleid))
    {
        return false;
    }
    Vehicle_gsParams[vehicleid][PARAMS_ENGINE] = engine_state;
    SetVehicleParamsEx(vehicleid, Vehicle_gsParams[vehicleid][PARAMS_ENGINE], Vehicle_gsParams[vehicleid][PARAMS_LIGHTS], Vehicle_gsParams[vehicleid][PARAMS_ALARM], Vehicle_gsParams[vehicleid][PARAMS_DOORS], Vehicle_gsParams[vehicleid][PARAMS_BONNET], Vehicle_gsParams[vehicleid][PARAMS_BOOT], Vehicle_gsParams[vehicleid][PARAMS_OBJECTIVE]);
    return true;
}

/*

Define o estado do motor.

id: veículoo ou grupo de veículoos que tentamos ligar o motor.

Retorna: Falso se o veículoo for invï¿½lido ou nï¿½o tiver combustï¿½vel suficiente, verdadeiro caso contrï¿½rio.

*/

stock Vehicle_TryTurningEngine(vehicleid)
{
    if(!IsValidVehicle(vehicleid) || Vehicle_GetFuelLevel(vehicleid, VEHICLE_UNIT_METRIC) == 0)
    {
        return false;
    }
    Vehicle_gsParams[vehicleid][PARAMS_ENGINE] = true;
    SetVehicleParamsEx(vehicleid, Vehicle_gsParams[vehicleid][PARAMS_ENGINE], Vehicle_gsParams[vehicleid][PARAMS_LIGHTS], Vehicle_gsParams[vehicleid][PARAMS_ALARM], Vehicle_gsParams[vehicleid][PARAMS_DOORS], Vehicle_gsParams[vehicleid][PARAMS_BONNET], Vehicle_gsParams[vehicleid][PARAMS_BOOT], Vehicle_gsParams[vehicleid][PARAMS_OBJECTIVE]);
    return true;
}

/*

Obtï¿½m o tipo de direï¿½ï¿½o do veículoo.

vehicleid: veículoo do qual obtemos o tipo de unidade.

Retorna: Tipo de conduï¿½ï¿½o do veículoo. 0 se o veículoo nï¿½o for criado.

*/

stock DRIVE_TYPE:Vehicle_GetDriveType(vehicleid)
{
    new model = GetVehicleModel(vehicleid) - 400;
    return (IsValidVehicle(vehicleid)) ? (Vehicle_Info[model][E_VEHICLE_DRIVE_TYPE]) : (DRIVE_INVALID);
}

/*

Obtï¿½m o tipo de motor do veículoo

vehicleid: veículoo do qual obtemos o tipo de motor.

Retorna: Tipo de conduï¿½ï¿½o do veículoo. 0 se o veículoo nï¿½o for criado.

*/

stock ENGINE_TYPE:Vehicle_GetEngineType(vehicleid)
{
    new model = GetVehicleModel(vehicleid) - 400;
    return ((IsValidVehicle(vehicleid)) ? (Vehicle_Info[model][E_VEHICLE_ENGINE_TYPE]) : (ENGINE_INVALID));
}

// Gasolina --------------------------------------------------------------------

new
	Float:Vehicle_gsFuelTankCapacity[MAX_VEHICLES],
	Float:Vehicle_gsFuelTankLevel[MAX_VEHICLES],
	Float:Vehicle_gsFuelConsumption[MAX_VEHICLES],
	Float:Vehicle_gsKilometersToEmpty[MAX_VEHICLES],
	Float:Vehicle_gsDistanceFromLastRefill[MAX_VEHICLES];

/*

Define a capacidade do tanque de combustï¿½vel do veículoo.

vehicleid: veículoo ou grupo de veículoos.
unit: Unidade em que definimos a capacidade.
amount: Quantidade a definir.

Retorna: Falso se o veículoo for invï¿½lido, verdadeiro caso contrï¿½rio.

*/

stock bool:Vehicle_SetFuelTankCapacity(vehicleid, VEHICLE_UNIT:unit, Float:amount)
{
    if(!IsValidVehicle(vehicleid))
    {
        return false;
    }
    if(unit == VEHICLE_UNIT_IMPERIAL)
    {
        Vehicle_gsFuelTankCapacity[vehicleid] = amount * 3.78541; // converter de volta para litros
    }
    else if(unit == VEHICLE_UNIT_METRIC)
    {
        Vehicle_gsFuelTankCapacity[vehicleid] = amount;
    }
    return true;
}

/*

Obtï¿½m a capacidade do tanque de combustï¿½vel do veículoo.

vehicleid: veículoo.
unit: Unidade em que obtemos capacidade.

Retorna: INVALID_VEHICLE_ID se o veículoo for invï¿½lido, caso contrï¿½rio, a capacidade do tanque.

*/

stock Float:Vehicle_GetFuelTankCapacity(vehicleid, VEHICLE_UNIT:unit)
{
    if(IsValidVehicle(vehicleid))
    {
        if(unit == VEHICLE_UNIT_IMPERIAL)
        {
            return Vehicle_gsFuelTankCapacity[vehicleid] * 0.26417205; // agora convertemos em galï¿½es desde getter
        }
        else if(unit == VEHICLE_UNIT_METRIC)
        {
            return Vehicle_gsFuelTankCapacity[vehicleid];
        }
    }
    return INVALID_VEHICLE_ID;
}

/*

Define o nï¿½vel de combustï¿½vel do veículoo.

vehicleid: veículoo ou grupo de veículoos.
unit: Unidade em que colocamos combustï¿½vel.
amount: Quantidade a definir.

Retorna: Falso se o veículoo for invï¿½lido ou a quantidade for maior que a capacidade, caso contrï¿½rio, verdadeiro.

*/

stock bool:Vehicle_SetFuelLevel(vehicleid, VEHICLE_UNIT:unit, Float:amount)
{
    if(!IsValidVehicle(vehicleid) || amount > Vehicle_GetFuelTankCapacity(vehicleid, unit))
    {
        return false;
    }
    if(unit == VEHICLE_UNIT_IMPERIAL)
    {
        Vehicle_gsFuelTankLevel[vehicleid] = amount * 3.78541; //litros
        Vehicle_gsDistanceFromLastRefill[vehicleid] = 0;
        Vehicle_gsKilometersToEmpty[vehicleid] = (Vehicle_gsFuelTankLevel[vehicleid] / Vehicle_gsFuelConsumption[vehicleid]) * 100;
    }
    else if(unit == VEHICLE_UNIT_METRIC)
    {
        Vehicle_gsFuelTankLevel[vehicleid] = amount;
        Vehicle_gsDistanceFromLastRefill[vehicleid] = 0;
        Vehicle_gsKilometersToEmpty[vehicleid] = (Vehicle_gsFuelTankLevel[vehicleid] / Vehicle_gsFuelConsumption[vehicleid]) * 100;
    }
    return true;
}

/*

Define o consumo de combustï¿½vel do veículoo.

vehicleid: veículoo ou grupo de veículoos.
unit: Unidade em que definimos o consumo.
amount: Valor a definir.

Retorna: Falso se o veículoo for invï¿½lido, verdadeiro caso contrï¿½rio.

*/

stock bool:Vehicle_SetFuelConsumption(vehicleid, VEHICLE_UNIT:unit, Float:amount)
{
    if(!IsValidVehicle(vehicleid))
    {
        return false;
    }
    if(unit == VEHICLE_UNIT_IMPERIAL)
    {
        Vehicle_gsFuelConsumption[vehicleid] = amount * 3.78541; //litros
    }
    else if(unit == VEHICLE_UNIT_METRIC)
    {
        Vehicle_gsFuelConsumption[vehicleid] = amount;
    }
    return true;
}

/*

Obtï¿½m o nï¿½vel de combustï¿½vel do veículoo.

vehicleid: veículoo.
unit: Unidade em que obtemos o nï¿½vel.

Retorna: INVALID_VEHICLE_ID se o veículoo for invï¿½lido, nï¿½vel de combustï¿½vel caso contrï¿½rio.

*/

stock Float:Vehicle_GetFuelLevel(vehicleid, VEHICLE_UNIT:unit)
{
    if(IsValidVehicle(vehicleid))
    {
        if(unit == VEHICLE_UNIT_IMPERIAL)
        {
            return Vehicle_gsFuelTankLevel[vehicleid] * 0.26417205; // galï¿½es
        }
        else if(unit == VEHICLE_UNIT_METRIC)
        {
            return Vehicle_gsFuelTankLevel[vehicleid];
        }
    }
    return INVALID_VEHICLE_ID;
}

/*

Obtï¿½m a taxa de consumo de combustï¿½vel do veículoo.

vehicleid: veículoo.
unit: Unidade em que obtemos a taxa de consumo.

Retorna: INVALID_VEHICLE_ID se o veículoo for invï¿½lido, caso contrï¿½rio taxa de consumo.

*/

stock Float:Vehicle_GetFuelConsumption(vehicleid, VEHICLE_UNIT:unit)
{
    if(IsValidVehicle(vehicleid))
    {
        if(unit == VEHICLE_UNIT_IMPERIAL)
        {
			// galï¿½es
			// se apenas convertermos, obteremos a taxa de consumo por 100 quilï¿½metros..
			// Taxa de consumo de combustï¿½vel (gal/km) = 30 l/km * 0,264172 = 7,92516 gal/km
			// Taxa de consumo de combustï¿½vel (gal/mi) = 7,92516 gal/km / 0,621371 = 12,74598 gal/mi

            return (Vehicle_gsFuelConsumption[vehicleid] * 0.26417205) / 0.621371;
        }
        else if(unit == VEHICLE_UNIT_METRIC)
        {
            return Vehicle_gsFuelConsumption[vehicleid];
        }
    }
    return INVALID_VEHICLE_ID;
}

/*

Obtï¿½m a distï¿½ncia que o veículoo pode percorrer com seu nï¿½vel de combustï¿½vel.

vehicleid: veículoo.
unit: Unidade em que obtemos a distï¿½ncia.

Retorna: INVALID_VEHICLE_ID se o veículoo for invï¿½lido, distï¿½ncia caso contrï¿½rio.

*/

stock Float:Vehicle_GetDistanceCanPass(vehicleid, VEHICLE_UNIT:unit)
{
    if(IsValidVehicle(vehicleid))
    {
        if(unit == VEHICLE_UNIT_IMPERIAL)
        {
            // milhas
            return Vehicle_gsKilometersToEmpty[vehicleid] * 0.621371;
        }
        else if(unit == VEHICLE_UNIT_METRIC)
        {
            return Vehicle_gsKilometersToEmpty[vehicleid];
        }
    }
    return INVALID_VEHICLE_ID;
}

/*

Obtï¿½m a distï¿½ncia do ï¿½ltimo reabastecimento do veículoo.

vehicleid: veículoo.
unit: Unidade em que obtemos a distï¿½ncia.

Retorna: INVALID_VEHICLE_ID se o veículoo for invï¿½lido, distï¿½ncia caso contrï¿½rio.

*/

stock Float:Vehicle_GetDistanceFromLastRefill(vehicleid, VEHICLE_UNIT:unit)
{
    if(IsValidVehicle(vehicleid))
    {
        if(unit == VEHICLE_UNIT_IMPERIAL)
        {
            // milhas
            return Vehicle_gsDistanceFromLastRefill[vehicleid] * 0.621371;
        }
        else if(unit == VEHICLE_UNIT_METRIC)
        {
            return Vehicle_gsDistanceFromLastRefill[vehicleid];
        }
    }
    return INVALID_VEHICLE_ID;
}

// se capacidade -1 entï¿½o quantidade infinita de combustï¿½vel
// timer na quilometragem

// Milhagem --------------------------------------------------------------------

static
    Float:Vehicle_gsDistanceTravelledTotalMiles[MAX_VEHICLES],
    Float:Vehicle_gsDistanceTravelledTotalKilometres[MAX_VEHICLES];

forward OnVehicleDrivenDistanceUpdate(vehicleid);

// Se nï¿½o conectarmos isso, a distï¿½ncia percorrida pelo veículoo aumentarï¿½ muito quando for teletransportado para longe

stock WC_SetVehiclePos(vehicleid, Float:x, Float:y, Float:z)
{
    Vehicle_gsPositionX[vehicleid] = x;
    Vehicle_gsPositionY[vehicleid] = y;
    Vehicle_gsPositionZ[vehicleid] = z;
    
    return SetVehiclePos(vehicleid, x, y, z);
}

#if defined _ALS_SetVehiclePos
	#undef SetVehiclePos
#else
	#define _ALS_SetVehiclePos
#endif
#define SetVehiclePos WC_SetVehiclePos

// - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

forward Vehicle_DistanceTravelled(vehicleid);
public Vehicle_DistanceTravelled(vehicleid)
{
    new Float:distance = GetVehicleDistanceFromPoint(vehicleid, Vehicle_gsPositionX[vehicleid], Vehicle_gsPositionY[vehicleid], Vehicle_gsPositionZ[vehicleid]);
    if(distance >= 0.005)
    {
        Vehicle_gsDistanceTravelledTotalKilometres[vehicleid] += (distance / 1000);
        Vehicle_gsDistanceTravelledTotalMiles[vehicleid] += ((distance / 1000) * 0.621371);

        if(Vehicle_GetEngineState(vehicleid) == VEHICLE_PARAMS_ON)
        {
            if(Vehicle_gsFuelTankCapacity[vehicleid] != -1)
            {
                if(Vehicle_gsFuelTankLevel[vehicleid] > 0)
                {
                    Vehicle_gsFuelTankLevel[vehicleid] -= (Vehicle_gsFuelConsumption[vehicleid] / 100) * (distance/1000);
                    Vehicle_gsKilometersToEmpty[vehicleid] -= distance / 1000;
                    Vehicle_gsDistanceFromLastRefill[vehicleid] += distance / 1000;
                }
                else if(Vehicle_gsFuelTankLevel[vehicleid] <= 0)
                {
                    Vehicle_SetEngineState(vehicleid, VEHICLE_PARAMS_OFF);
                    Vehicle_gsFuelTankLevel[vehicleid] = 0;
                    Vehicle_gsKilometersToEmpty[vehicleid] = 0;
                }
            }
        }

        CallLocalFunction("OnVehicleDrivenDistanceUpdate", "i", vehicleid);
        GetVehiclePos(vehicleid, Vehicle_gsPositionX[vehicleid], Vehicle_gsPositionY[vehicleid], Vehicle_gsPositionZ[vehicleid]);
    }
}

/*

Obtï¿½m a distï¿½ncia percorrida pelo veículoo.

vehicleid: veículoo do qual obter a distï¿½ncia percorrida.
unit: Unidade em que retornamos a distï¿½ncia.

Retorna: Distï¿½ncia percorrida.

*/

stock Float:Vehicle_GetDistanceTravelled(vehicleid, VEHICLE_UNIT:unit)
{
    if(!IsValidVehicle(vehicleid))
    {
        return INVALID_VEHICLE_ID;
    }
    if(unit == VEHICLE_UNIT_IMPERIAL)
    {
	    return Vehicle_gsDistanceTravelledTotalMiles[vehicleid];
    }
    else if(unit == VEHICLE_UNIT_METRIC)
    {
        return Vehicle_gsDistanceTravelledTotalKilometres[vehicleid];
    }
    return INVALID_VEHICLE_ID;
}

/*

Define a distï¿½ncia percorrida pelo veículoo.

vehicleid: veículoo para definir a distï¿½ncia percorrida.
unit: Distï¿½ncia que definimos
distance: Distï¿½ncia que definimos.

Retorna: Falso se o veículoo for invï¿½lido, caso contrï¿½rio, verdadeiro.

*/

stock bool:Vehicle_SetDistanceTravelled(vehicleid, VEHICLE_UNIT:unit, Float:distance)
{
	if(IsValidVehicle(vehicleid))
    {
        if(unit == VEHICLE_UNIT_METRIC)
        {
            Vehicle_gsDistanceTravelledTotalKilometres[vehicleid] = distance;
            Vehicle_gsDistanceTravelledTotalMiles[vehicleid] = distance * 0.621371;
        }
        else if(unit == VEHICLE_UNIT_IMPERIAL)
        {
            Vehicle_gsDistanceTravelledTotalMiles[vehicleid] = distance;
            Vehicle_gsDistanceTravelledTotalKilometres[vehicleid] = distance * 1.609344;
        }
        return true;
    }
	return false;
}
