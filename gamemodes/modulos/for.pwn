#define MAX_EMPREGOS 21

// Jogador
new Iterator:PlayerLogged<MAX_PLAYERS>;

new Iterator:forOrganizacoes[MAX_ORGS]<MAX_PLAYERS>;
new Iterator:forEmpregos[MAX_EMPREGOS]<MAX_PLAYERS>;

new Iterator:forCops<MAX_PLAYERS>;

new Iterator:forArenas<MAX_PLAYERS>;
new Iterator:forArena[3]<MAX_PLAYERS>;

new Iterator:forAdmins<MAX_PLAYERS>;
new Iterator:forHelpers<MAX_PLAYERS>;
new Iterator:forAdminsHelpers<MAX_PLAYERS>;

new Iterator:forVeiculos<MAX_PLAYERS>;
new Iterator:forVehInventario<MAX_PLAYERS>;

new Iterator:forMorro<MAX_PLAYERS>;
new Iterator:forCasarao<MAX_PLAYERS>;

new Iterator:forSocioVIP<MAX_PLAYERS>;
new Iterator:forAtendimento<MAX_PLAYERS>;

new Iterator:forTerritorio<MAX_PLAYERS>;
new Iterator:forRadinho<MAX_PLAYERS>;

new Iterator:forRadialista<MAX_PLAYERS>;
new Iterator:forOuvinteRadio<MAX_PLAYERS>;

/*new Iterator:forUbers<MAX_PLAYERS>;
new Iterator:forUbers_pediu<MAX_PLAYERS>;*/

new Iterator:forCorrida<MAX_PLAYERS>;
new Iterator:forYoutubers<MAX_PLAYERS>;

// Veiculo

new Iterator:Veiculos<MAX_VEHICLES>;
new	Iterator:orgsVeiculos[MAX_ORGS]<MAX_VEHICLES>;
new	Iterator:empregosVeiculos[MAX_EMPREGOS]<MAX_VEHICLES>;
new	Iterator:playersVeiculos[MAX_PLAYERS]<MAX_VEHICLES>;
new	Iterator:veiculosCriados<MAX_VEHICLES>;
new Iterator:veiculosDentro[MAX_VEHICLES]<MAX_PLAYERS>;
new Iterator:veiculosDerby<MAX_VEHICLES>;
new Iterator:VeiculosPlayer<MAX_VEHICLES>;

// Compras
new
    Iterator:comprasObjetos[MAX_PLAYERS]<sizeof(ListaObjeto)>,
    Iterator:comprasMercadoNegro[MAX_PLAYERS]<sizeof(ListaMN)>,
    Iterator:comprasBinco[MAX_PLAYERS]<sizeof(ListaBinco)>,
    Iterator:comprasZIP[MAX_PLAYERS]<sizeof(ListaZIP)>,
    Iterator:comprasHospital[MAX_PLAYERS]<sizeof(ListaHospital)>;

// Stock
forward foreachInit();
public foreachInit()
{
    Iter_Init(forOrganizacoes);
    Iter_Init(forEmpregos);
    Iter_Init(forArena);

    Iter_Init(orgsVeiculos);
    Iter_Init(empregosVeiculos);
    Iter_Init(playersVeiculos);
    Iter_Init(veiculosDentro);

    Iter_Init(comprasObjetos);
    Iter_Init(comprasMercadoNegro);
    Iter_Init(comprasBinco);
    Iter_Init(comprasZIP);
    Iter_Init(comprasHospital);
    return 1;
}

/* Modelo

if(!Iter_Contains(forMorro, playerid))
    Iter_Add(forMorro, playerid);

if(Iter_Contains(forMorro, playerid))
    Iter_Remove(forMorro, playerid);

*/
