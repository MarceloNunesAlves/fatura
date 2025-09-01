object Form1: TForm1
  Left = 193
  Top = 106
  Width = 556
  Height = 416
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 280
    Top = 184
    Width = 73
    Height = 25
    Caption = 'Confimar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 216
    Width = 537
    Height = 169
    DataSource = DataSource1
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 449
    Height = 49
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 16
      Width = 33
      Height = 13
      Caption = 'Inicial :'
    end
    object Label2: TLabel
      Left = 168
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Final :'
    end
    object Label3: TLabel
      Left = 312
      Top = 16
      Width = 50
      Height = 13
      Caption = 'NF Inicial :'
    end
    object edt1: TMaskEdit
      Left = 72
      Top = 16
      Width = 81
      Height = 21
      EditMask = '!99/99/00;1; '
      MaxLength = 8
      TabOrder = 0
      Text = '  /  /  '
    end
    object edt2: TMaskEdit
      Left = 208
      Top = 16
      Width = 81
      Height = 21
      EditMask = '!99/99/00;1; '
      MaxLength = 8
      TabOrder = 1
      Text = '  /  /  '
    end
    object edt3: TEdit
      Left = 376
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 2
    end
  end
  object DBGrid2: TDBGrid
    Left = 8
    Top = 56
    Width = 537
    Height = 121
    DataSource = DataSource2
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Button2: TButton
    Left = 464
    Top = 16
    Width = 75
    Height = 25
    Caption = 'Processar'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 192
    Top = 184
    Width = 75
    Height = 25
    Caption = 'Analise'
    TabOrder = 2
    OnClick = Button3Click
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'DES12'
    TableName = 'nf_emitida.DB'
    Left = 56
    Top = 112
    object Table1CD_CNPJ_CPF_DEC: TStringField
      FieldName = 'CD_CNPJ_CPF_DEC'
      Required = True
      Size = 14
    end
    object Table1CD_CCM_DEC: TStringField
      FieldName = 'CD_CCM_DEC'
      Required = True
      Size = 8
    end
    object Table1TP_NF: TStringField
      FieldName = 'TP_NF'
      Required = True
      Size = 5
    end
    object Table1TP_SERIE_NF: TStringField
      FieldName = 'TP_SERIE_NF'
      Required = True
      Size = 5
    end
    object Table1NR_NF: TIntegerField
      FieldName = 'NR_NF'
      Required = True
    end
    object Table1DT_MES: TDateField
      FieldName = 'DT_MES'
      Required = True
    end
    object Table1TP_DF: TStringField
      FieldName = 'TP_DF'
      Required = True
      Size = 1
    end
    object Table1NR_SERV: TStringField
      FieldName = 'NR_SERV'
      Required = True
      Size = 5
    end
    object Table1IN_SIT_NF: TStringField
      FieldName = 'IN_SIT_NF'
      Required = True
      Size = 1
    end
    object Table1DT_EMIS_NF: TDateField
      FieldName = 'DT_EMIS_NF'
    end
    object Table1VL_NF: TCurrencyField
      FieldName = 'VL_NF'
    end
    object Table1VL_DED_NF: TCurrencyField
      FieldName = 'VL_DED_NF'
    end
    object Table1PC_ISS_NF: TFloatField
      FieldName = 'PC_ISS_NF'
    end
    object Table1VL_ISS_TOM: TCurrencyField
      FieldName = 'VL_ISS_TOM'
    end
    object Table1CD_CNPJ_CPF_TOM: TStringField
      FieldName = 'CD_CNPJ_CPF_TOM'
      Size = 14
    end
    object Table1NM_MUNI_NF: TStringField
      FieldName = 'NM_MUNI_NF'
      Size = 50
    end
    object Table1DC_OBS_NF: TStringField
      FieldName = 'DC_OBS_NF'
      Size = 200
    end
    object Table1IN_DAMSP_NF: TStringField
      FieldName = 'IN_DAMSP_NF'
      Size = 1
    end
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'sce'
    SQL.Strings = (
      
        'SELECT Cond.Cod, Cond.Nome, Cond.Cnpjsm, Fatura.Nf, Fatura.Noper' +
        ', Fatura.Preserv, Fatura.Datae, Fatura.Cod, Fatura.Total, Fatura' +
        '.Imposto, Fatura.Cl, Fatura.Irrf, Fatura.Totalm, Fatura.Virrf, F' +
        'atura.Venc, Fatura.Canc'
      'FROM "COND.DB" Cond'
      '   INNER JOIN "FATURA.DB" Fatura'
      '   ON  (Fatura.Cod = Cond.Cod)  '
      'WHERE Fatura.Datae>=:pi'
      'AND Fatura.Datae<=:pf'
      'AND Fatura.Nf>=:pnf')
    Left = 16
    Top = 112
    ParamData = <
      item
        DataType = ftDate
        Name = 'pi'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'pf'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pnf'
        ParamType = ptInput
      end>
    object Query1Cod: TIntegerField
      FieldName = 'Cod'
      Origin = 'FATURA."COND.DB".Cod'
    end
    object Query1Nome: TStringField
      FieldName = 'Nome'
      Origin = 'FATURA."COND.DB".Nome'
      Size = 50
    end
    object Query1Cnpjsm: TStringField
      FieldName = 'Cnpjsm'
      Origin = 'FATURA."COND.DB".Cnpjsm'
      Size = 18
    end
    object Query1Nf: TIntegerField
      FieldName = 'Nf'
      Origin = 'FATURA."FATURA.DB".Nf'
    end
    object Query1Noper: TStringField
      FieldName = 'Noper'
      Origin = 'FATURA."FATURA.DB".Noper'
    end
    object Query1Preserv: TStringField
      FieldName = 'Preserv'
      Origin = 'FATURA."FATURA.DB".Preserv'
      Size = 30
    end
    object Query1Datae: TDateField
      FieldName = 'Datae'
      Origin = 'FATURA."FATURA.DB".Datae'
    end
    object Query1Cod_1: TIntegerField
      FieldName = 'Cod_1'
      Origin = 'FATURA."FATURA.DB".Cod'
    end
    object Query1Total: TFloatField
      FieldName = 'Total'
      Origin = 'FATURA."FATURA.DB".Total'
    end
    object Query1Imposto: TBooleanField
      FieldName = 'Imposto'
      Origin = 'FATURA."FATURA.DB".Imposto'
    end
    object Query1Cl: TStringField
      FieldName = 'Cl'
      Origin = 'FATURA."FATURA.DB".Cl'
      Size = 1
    end
    object Query1Irrf: TBooleanField
      FieldName = 'Irrf'
      Origin = 'FATURA."FATURA.DB".Irrf'
    end
    object Query1Totalm: TBooleanField
      FieldName = 'Totalm'
      Origin = 'FATURA."FATURA.DB".Totalm'
    end
    object Query1Virrf: TFloatField
      FieldName = 'Virrf'
      Origin = 'FATURA."FATURA.DB".Virrf'
    end
    object Query1Venc: TStringField
      FieldName = 'Venc'
      Origin = 'FATURA."FATURA.DB".Venc'
    end
    object Query1Canc: TBooleanField
      FieldName = 'Canc'
      Origin = 'FATURA."FATURA.DB".Canc'
    end
  end
  object DataSource1: TDataSource
    DataSet = Table1
    Left = 96
    Top = 112
  end
  object DataSource2: TDataSource
    DataSet = Query1
    Left = 16
    Top = 144
  end
  object Query2: TQuery
    Active = True
    DatabaseName = 'sce'
    SQL.Strings = (
      
        'SELECT Cond.Cod, Cond.Nome, Cond.Cnpjsm, Fatura.Nf, Fatura.Noper' +
        ', Fatura.Preserv, Fatura.Datae, Fatura.Cod, Fatura.Total, Fatura' +
        '.Imposto, Fatura.Cl, Fatura.Irrf, Fatura.Totalm, Fatura.Virrf, F' +
        'atura.Venc, Fatura.Canc'
      'FROM "COND.DB" Cond'
      '   INNER JOIN "FATURA.DB" Fatura'
      '   ON  (Fatura.Cod = Cond.Cod)  '
      'WHERE Fatura.Datae>=:pi'
      'AND Fatura.Datae<=:pf'
      'AND Fatura.Nf>=:pnf')
    Left = 48
    Top = 144
    ParamData = <
      item
        DataType = ftDate
        Name = 'pi'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'pf'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pnf'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'Cod'
      Origin = 'FATURA."COND.DB".Cod'
    end
    object StringField1: TStringField
      FieldName = 'Nome'
      Origin = 'FATURA."COND.DB".Nome'
      Size = 50
    end
    object StringField2: TStringField
      FieldName = 'Cnpjsm'
      Origin = 'FATURA."COND.DB".Cnpjsm'
      Size = 18
    end
    object IntegerField2: TIntegerField
      FieldName = 'Nf'
      Origin = 'FATURA."FATURA.DB".Nf'
    end
    object StringField3: TStringField
      FieldName = 'Noper'
      Origin = 'FATURA."FATURA.DB".Noper'
    end
    object StringField4: TStringField
      FieldName = 'Preserv'
      Origin = 'FATURA."FATURA.DB".Preserv'
      Size = 30
    end
    object DateField1: TDateField
      FieldName = 'Datae'
      Origin = 'FATURA."FATURA.DB".Datae'
    end
    object IntegerField3: TIntegerField
      FieldName = 'Cod_1'
      Origin = 'FATURA."FATURA.DB".Cod'
    end
    object FloatField1: TFloatField
      FieldName = 'Total'
      Origin = 'FATURA."FATURA.DB".Total'
    end
    object BooleanField1: TBooleanField
      FieldName = 'Imposto'
      Origin = 'FATURA."FATURA.DB".Imposto'
    end
    object StringField5: TStringField
      FieldName = 'Cl'
      Origin = 'FATURA."FATURA.DB".Cl'
      Size = 1
    end
    object BooleanField2: TBooleanField
      FieldName = 'Irrf'
      Origin = 'FATURA."FATURA.DB".Irrf'
    end
    object BooleanField3: TBooleanField
      FieldName = 'Totalm'
      Origin = 'FATURA."FATURA.DB".Totalm'
    end
    object FloatField2: TFloatField
      FieldName = 'Virrf'
      Origin = 'FATURA."FATURA.DB".Virrf'
    end
    object StringField6: TStringField
      FieldName = 'Venc'
      Origin = 'FATURA."FATURA.DB".Venc'
    end
    object BooleanField4: TBooleanField
      FieldName = 'Canc'
      Origin = 'FATURA."FATURA.DB".Canc'
    end
  end
end
