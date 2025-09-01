unit tfdes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBCtrls, StdCtrls, Mask, DBTables, Grids, DBGrids;

type
  TForm1 = class(TForm)
    Table1: TTable;
    Query1: TQuery;
    Button1: TButton;
    Table1CD_CNPJ_CPF_DEC: TStringField;
    Table1CD_CCM_DEC: TStringField;
    Table1TP_NF: TStringField;
    Table1TP_SERIE_NF: TStringField;
    Table1NR_NF: TIntegerField;
    Table1DT_MES: TDateField;
    Table1TP_DF: TStringField;
    Table1NR_SERV: TStringField;
    Table1IN_SIT_NF: TStringField;
    Table1DT_EMIS_NF: TDateField;
    Table1VL_NF: TCurrencyField;
    Table1VL_DED_NF: TCurrencyField;
    Table1PC_ISS_NF: TFloatField;
    Table1VL_ISS_TOM: TCurrencyField;
    Table1CD_CNPJ_CPF_TOM: TStringField;
    Table1NM_MUNI_NF: TStringField;
    Table1DC_OBS_NF: TStringField;
    Table1IN_DAMSP_NF: TStringField;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    Query1Cod: TIntegerField;
    Query1Nome: TStringField;
    Query1Cnpjsm: TStringField;
    Query1Nf: TIntegerField;
    Query1Noper: TStringField;
    Query1Preserv: TStringField;
    Query1Datae: TDateField;
    Query1Cod_1: TIntegerField;
    Query1Total: TFloatField;
    Query1Imposto: TBooleanField;
    Query1Cl: TStringField;
    Query1Irrf: TBooleanField;
    Query1Totalm: TBooleanField;
    Query1Virrf: TFloatField;
    Query1Venc: TStringField;
    Query1Canc: TBooleanField;
    GroupBox1: TGroupBox;
    edt1: TMaskEdit;
    edt2: TMaskEdit;
    edt3: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DBGrid2: TDBGrid;
    Button2: TButton;
    DataSource2: TDataSource;
    Button3: TButton;
    Query2: TQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    IntegerField2: TIntegerField;
    StringField3: TStringField;
    StringField4: TStringField;
    DateField1: TDateField;
    IntegerField3: TIntegerField;
    FloatField1: TFloatField;
    BooleanField1: TBooleanField;
    StringField5: TStringField;
    BooleanField2: TBooleanField;
    BooleanField3: TBooleanField;
    FloatField2: TFloatField;
    StringField6: TStringField;
    BooleanField4: TBooleanField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
var x:integer;
begin
  query1.Active := false;
  query1.Params[0].Value := edt1.Text ;
  query1.Params[1].Value := edt2.Text ;
  query1.Params[2].Value := edt3.Text ;
  query1.Active := true;
  for x:=0 to query1.RecordCount-1 do
  begin
       table1.Insert;
       table1.Fields[0].Value := '60885175000155';
       table1.Fields[1].Value := '11213400';
       table1.Fields[2].Value := 'NFS';
       table1.Fields[3].Value := 'A';
       table1.Fields[4].Value := Query1Nf.Value;
       table1.Fields[5].Value := strtodate(edt1.Text);
       table1.Fields[6].Value := 'N';
       table1.Fields[7].Value := '03212';
       table1.Fields[8].Value := 'T';
       table1.Fields[9].Value :=  query1datae.Value;
       if Query1Canc.Value = true then
       begin
          table1.Fields[10].Value:=0;
       end
       else begin
          table1.Fields[10].Value := Query1Total.Value;
       end;
       table1.Fields[11].Value := '0,00';
       table1.Fields[12].Value := '5,00';
       table1.Fields[13].Value := '0,00';
       table1.Fields[14].Value := Query1Cnpjsm.Value;
       table1.Fields[15].Value := 'SÃO PAULO';
       table1.Fields[16].Value := '';
       table1.Fields[17].Value := 'N';
       table1.Post ;
       query1.Next;
    end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  query1.Active := false;
  query1.Params[0].Value := edt1.Text ;
  query1.Params[1].Value := edt2.Text ;
  query1.Params[2].Value := edt3.Text ;
  query1.Active := true;
  query2.Active := false;
  query2.Params[0].Value := edt1.Text ;
  query2.Params[1].Value := edt2.Text ;
  query2.Params[2].Value := edt3.Text ;
  query2.Active := true;
end;

procedure TForm1.Button3Click(Sender: TObject);
var x,y,cod,cont:integer;
    msg:string;
    total:real;
begin
   total:=0;
   msg:='Existe -> ';
   query1.First;
   for x:=0 to query1.RecordCount-1 do
   begin
      cod:=Query1Cod.AsInteger;
      query2.First;
      cont:=0;
      for y:=0 to query2.RecordCount-1 do
      begin
         if cod=Query2.Fields[0].AsInteger then
         begin
            if not Query2.Fields[15].AsBoolean then
            begin
              cont:=cont+1;
            end;
         end;
         Query2.Next;
      end;
      if cont>1 then
      begin
         msg:=msg+' cond. ->'+inttostr(cod)+' = '+inttostr(cont)+' <> ';
      end;
      if not Query1.Fields[15].AsBoolean then
      begin
           total:=total+Query1Total.Value;
      end;
      Query1.Next;
    end;
    showmessage(msg+' Total = '+floattostr(total));
    query1.First;
end;

end.
