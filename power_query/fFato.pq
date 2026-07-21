let
    Fonte = Excel.Workbook(File.Contents("C:\Users\jessi\OneDrive\Documentos\TCC\LISTAGEM DE DADOS - Tianguá (Sem alterações).xlsx"), null, true),
    Dados_Sheet = Fonte{[Item="Dados",Kind="Sheet"]}[Data],
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(Dados_Sheet, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos",{{"Cod_Pessoa", Int64.Type}, {"cod_matricula", Int64.Type}, {"ano_letivo_ini", Int64.Type}, {"Periodo_letivo_ini", Int64.Type}, {"__Dt_Conclusao_Curso", type date}, {"Desc_Instituicao", type text}, {"Ano_Let_Atual", Int64.Type}, {"Periodo_Let_Atual", Int64.Type}, {"Periodo_Atual", Int64.Type}, {"Dt_Nascimento", type date}, {"Código curso ", type text}, {"desc_curso", type text}, {"sexo", type text}, {"Cidade Residência", type text}, {"Forma de Ingresso", type text}, {"Ano_Conclusao_1_Grau", Int64.Type}, {"Ano_Conclusao_2_Grau", Int64.Type}, {"necessidades_especiais", type text}, {"Desc_Cor", type text}, {"Profissao", type text}, {"Cod_Grau_Instrucao", type text}, {"Coeficiente_Rendimento", type number}, {"DESC_NACIONALIDADE", type text}, {"Desc_Naturalidade", type text}, {"Desc_Turno", type text}, {"Desc_Estado_Civil", type text}, {"Desc_Estado_Civil_Pais", type text}, {"BOLSA_FAMILIA", Int64.Type}, {"BOLSA_ESCOLA", Int64.Type}, {"Desc_renda_familiar", type text}, {"Desc_Tipo_Escola_Origem", type text}, {"Desc_Renda_Per_Capita", type text}, {"Desc_Renda_Per_Capita_PNP", type text}, {"Desc_Sit_Matricula", type text}, {"Nivel_Ensino", type text}, {"Desc_Renda_Per_Capita_SIG", type text}, {"Desc_Cota", type text}, {"Desc_Modalidade_Curso", type text}, {"Percentual_Frequencia", type number}}),
    #"Colunas Renomeadas" = Table.RenameColumns(#"Tipo Alterado",{{"__Dt_Conclusao_Curso", "__Dt_Conclusao_Curso"}}),
    #"Valor Substituído" = Table.ReplaceValue(#"Colunas Renomeadas",null,"Nenhuma",Replacer.ReplaceValue,{"necessidades_especiais"}),
    #"Tipo Alterado1" = Table.TransformColumnTypes(#"Valor Substituído",{{"BOLSA_FAMILIA", type text}}),
    #"Valor Substituído1" = Table.ReplaceValue(#"Tipo Alterado1",null,"Não",Replacer.ReplaceValue,{"BOLSA_FAMILIA"}),
    #"Valor Substituído2" = Table.ReplaceValue(#"Valor Substituído1","1","Sim",Replacer.ReplaceText,{"BOLSA_FAMILIA"}),
    #"Valor Substituído3" = Table.ReplaceValue(#"Valor Substituído2","0","Não",Replacer.ReplaceText,{"BOLSA_FAMILIA"}),
    #"Tipo Alterado2" = Table.TransformColumnTypes(#"Valor Substituído3",{{"BOLSA_ESCOLA", type text}}),
    #"Valor Substituído4" = Table.ReplaceValue(#"Tipo Alterado2",null,"Não",Replacer.ReplaceValue,{"BOLSA_ESCOLA"}),
    #"Valor Substituído5" = Table.ReplaceValue(#"Valor Substituído4","0","Não",Replacer.ReplaceText,{"BOLSA_ESCOLA"}),
    #"Valor Substituído6" = Table.ReplaceValue(#"Valor Substituído5","1","Sim",Replacer.ReplaceText,{"BOLSA_ESCOLA"}),
    #"Colocar Cada Palavra Em Maiúscula" = Table.TransformColumns(#"Valor Substituído6",{{"Desc_Instituicao", Text.Proper, type text}}),
    #"Personalização Adicionada" = Table.AddColumn(#"Colocar Cada Palavra Em Maiúscula", "Idade", each
if Date.Year([Dt_Nascimento]) < [ano_letivo_ini] then [ano_letivo_ini]-(Date.Year([Dt_Nascimento])) else [Dt_Nascimento] = "NULL"),
    #"Tipo Alterado3" = Table.TransformColumnTypes(#"Personalização Adicionada",{{"Idade", Int64.Type}}),
    #"Linhas Filtradas" = Table.SelectRows(#"Tipo Alterado3", each [Idade] >= 13 and [Idade] <= 95),
    #"Linhas Filtradas1" = Table.SelectRows(#"Linhas Filtradas", each [ano_letivo_ini] >= 1980 and [ano_letivo_ini] <= 2025)
in
    #"Linhas Filtradas1"