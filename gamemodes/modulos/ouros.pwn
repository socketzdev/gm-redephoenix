new Ouros_Valor = 1000000;

forward OnOurosUpdate();
public OnOurosUpdate()
{
    new Ouros_Update = random(2),
    	Ouros_NewValue = random(Ouros_Valor / 100);

    switch(Ouros_Update)
    {
    	case 0: Ouros_Valor -= Ouros_NewValue, VerificarOuros(), EscreverLog_MySQL("ValorizacaoOuros", "O Ouro acaba de ser desvalorizado para o valor de R$%s (-R$%s)!", ConvertMoney(Ouros_Valor), ConvertMoney(Ouros_NewValue));
    	case 1: Ouros_Valor += Ouros_NewValue, VerificarOuros(), EscreverLog_MySQL("ValorizacaoOuros", "O Ouro acaba de ser valorizado para o valor de R$%s (+R$%s)!", ConvertMoney(Ouros_Valor), ConvertMoney(Ouros_NewValue));
    }

    SendClientMessageToAll(0xFFD700FF, fmat_return("[Bolsa de Valores] O valor do Ouro acaba de ser atualizado para R$%s!", ConvertMoney(Ouros_Valor)));
    mysql_tquery(MySQL, fmat_return("UPDATE `stuff` SET `Ouros` = %d;", Ouros_Valor));
   	return 1;
}

stock VerificarOuros()
{
    if(Ouros_Valor > 1300000)
        Ouros_Valor = 1300000;
    else if(Ouros_Valor < 900000)
        Ouros_Valor = 900000;
    return 1;
}
