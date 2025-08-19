unit uMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Spin, Grids, Buttons;

type
  TCell = class (TObject)
          public
            str   : string;
            lstcand : TStringList;
            cmb   : TComboBox;
            constructor Create;
            destructor Destroy; override;
          end;

  TfMain = class(TForm)
    stBar: TStatusBar;
    Label1: TLabel;
    eFileName: TEdit;
    OpenDialog1: TOpenDialog;
    SpeedButton1: TSpeedButton;
    btnInit: TButton;
    btnSolve: TButton;
    mPasso: TMemo;
    Label2: TLabel;
    GroupBox1: TGroupBox;
    Edit1: TComboBox;
    Edit2: TComboBox;
    Edit3: TComboBox;
    Edit4: TComboBox;
    Edit5: TComboBox;
    Edit6: TComboBox;
    Edit7: TComboBox;
    Edit8: TComboBox;
    Edit9: TComboBox;
    GroupBox2: TGroupBox;
    Edit10: TComboBox;
    Edit11: TComboBox;
    Edit12: TComboBox;
    Edit13: TComboBox;
    Edit14: TComboBox;
    Edit15: TComboBox;
    Edit16: TComboBox;
    Edit17: TComboBox;
    Edit18: TComboBox;
    GroupBox3: TGroupBox;
    Edit19: TComboBox;
    Edit20: TComboBox;
    Edit21: TComboBox;
    Edit22: TComboBox;
    Edit23: TComboBox;
    Edit24: TComboBox;
    Edit25: TComboBox;
    Edit26: TComboBox;
    Edit27: TComboBox;
    GroupBox4: TGroupBox;
    Edit28: TComboBox;
    Edit29: TComboBox;
    Edit30: TComboBox;
    Edit31: TComboBox;
    Edit32: TComboBox;
    Edit33: TComboBox;
    Edit34: TComboBox;
    Edit35: TComboBox;
    Edit36: TComboBox;
    GroupBox6: TGroupBox;
    Edit46: TComboBox;
    Edit47: TComboBox;
    Edit48: TComboBox;
    Edit49: TComboBox;
    Edit50: TComboBox;
    Edit51: TComboBox;
    Edit52: TComboBox;
    Edit53: TComboBox;
    Edit54: TComboBox;
    GroupBox7: TGroupBox;
    Edit55: TComboBox;
    Edit56: TComboBox;
    Edit57: TComboBox;
    Edit58: TComboBox;
    Edit59: TComboBox;
    Edit60: TComboBox;
    Edit61: TComboBox;
    Edit62: TComboBox;
    Edit63: TComboBox;
    GroupBox9: TGroupBox;
    Edit73: TComboBox;
    Edit74: TComboBox;
    Edit75: TComboBox;
    Edit76: TComboBox;
    Edit77: TComboBox;
    Edit78: TComboBox;
    Edit79: TComboBox;
    Edit80: TComboBox;
    Edit81: TComboBox;
    GroupBox5: TGroupBox;
    Edit37: TComboBox;
    Edit38: TComboBox;
    Edit39: TComboBox;
    Edit40: TComboBox;
    Edit41: TComboBox;
    Edit42: TComboBox;
    Edit43: TComboBox;
    Edit44: TComboBox;
    Edit45: TComboBox;
    GroupBox8: TGroupBox;
    Edit64: TComboBox;
    Edit65: TComboBox;
    Edit66: TComboBox;
    Edit67: TComboBox;
    Edit68: TComboBox;
    Edit69: TComboBox;
    Edit70: TComboBox;
    Edit71: TComboBox;
    Edit72: TComboBox;
    btnCheck: TButton;
    stObs: TStaticText;
    GroupBox10: TGroupBox;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    StaticText9: TStaticText;
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnInitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSolveClick(Sender: TObject);
    procedure btnCheckClick(Sender: TObject);
    procedure ChangeColor(Sender: TObject);
  private
    { Private declarations }
    lstcountry : TStringList;
    table : array [1..9, 1..9] of TCell;
    chkdiag : boolean;
    lstpasso : TStringList;
    procedure DeleteCandidate(strval : string; linha, coluna : integer);
    procedure CheckTable(showresult : boolean);
    function ChkDone : boolean;
    function ExisteNaLinha(strval : string; linha : integer) : boolean;
    function ExisteNaColuna(strval : string; coluna: integer) : boolean;
    function ExisteNaDiagonal(strval : string; linha, coluna: integer) : boolean;
    function ExisteAlternativaLinha(strval : string; linha, coluna: integer) : boolean;
    function ExisteAlternativaColuna(strval : string; linha, coluna: integer) : boolean;
    function FindComponent(tag : integer) : TComponent;
  public
    { Public declarations }
  end;

var
  fMain: TfMain;

implementation

{$R *.dfm}

Uses
  StarStrMngr;

procedure TfMain.SpeedButton1Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    eFileName.Text := OpenDialog1.FileName;
    btnInitClick(Sender);
  end;
end;

procedure TfMain.btnInitClick(Sender: TObject);
var
  f : textfile;
  line : string;
  i, j, k : integer;
  str : string;
begin
  if eFileName.Text = '' then
  begin
    ShowMessage('Favor informar o nome do arquivo primeiro !');
    exit;
  end;
  lstcountry.Clear;
  lstpasso.Clear;
  chkdiag := false;
  AssignFile(f, eFileName.Text);
  try
    Reset(f);
    readln(f, line);
    if line = '[Check diagonal]' then
    begin
      chkdiag := true;
      repeat
        readln(f, line);
      until eof(f) or (line = '[Countries]');
    end;
    if line = '[Countries]' then
    begin
      for i := 1 to 9 do
      begin
        readln(f, line);
        lstcountry.Add(line);
        TStaticText(FindComponent(i)).Caption := line;
      end;
    end;
    for i := 1 to 9 do
      for j := 1 to 9 do
      begin
        table[i, j].str := '';
        table[i, j].lstcand.Text := lstcountry.Text;
        table[i, j].cmb.Font.Style := [];
        table[i, j].cmb.Items.Text := lstcountry.Text;
        table[i, j].cmb.ItemIndex := -1;
        table[i, j].cmb.AutoDropDown := true;
        table[i, j].cmb.Style := csDropDownList;
        table[i, j].cmb.Font.Color := clWindowText;
        table[i, j].cmb.Color := clWindow;
        table[i, j].cmb.Enabled := true;
      end;
    repeat
      readln(f, line);
    until eof(f) or (line = '[Table]');
    for i := 1 to 9 do
    begin
      readln(f, line);
      for j := 1 to 9 do
      begin
        str := RetiraPalavra2(line, ';');
        if str <> '' then
        begin
          k := lstcountry.IndexOf(str);
          if k >= 0 then
          begin
            table[i, j].str := str;
            table[i, j].lstcand.Clear;
            table[i, j].cmb.ItemIndex := k;
            table[i, j].cmb.Font.Style := [fsBold];
            table[i, j].cmb.Color := clInactiveCaption;
            DeleteCandidate(table[i, j].str, i, j);
            table[i, j].cmb.Enabled := false;
          end;
        end;
      end;
    end;
  finally
    CloseFile(f);
  end;
  if chkdiag then
    stObs.Caption := 'Obs.: Não pode haver repetição nas diagonais'
  else
    stObs.Caption := '';
end;

procedure TfMain.FormShow(Sender: TObject);
var i, j : integer;
begin
  lstcountry := TStringList.Create;
  lstpasso := TStringList.Create;
  for i := 1 to 9 do
    for j := 1 to 9 do
    begin
      table[i, j] := TCell.Create;
      table[i, j].cmb := TComboBox(FindComponent(i*10+j));
      table[i, j].cmb.OnChange := ChangeColor;
    end;
end;

procedure TfMain.FormClose(Sender: TObject; var Action: TCloseAction);
var i, j : integer;
begin
  lstcountry.Free;
  lstpasso.free;
  for i := 1 to 9 do
    for j := 1 to 9 do
      table[i, j].free;
end;

procedure TfMain.btnSolveClick(Sender: TObject);
var
  n : integer;
  done : boolean;
begin
  n := 0;
  repeat
    CheckTable(true);
    done := ChkDone;
    inc(n);
  until done or (n > 100);
  mPasso.Lines.Text := lstpasso.Text;
end;

function TfMain.ChkDone: boolean;
var i, j : integer;
begin
  Result := true;
  for i := 1 to 9 do
    for j := 1 to 9 do
      if table[i, j].str = '' then
      begin
        Result := false;
        exit;
      end;
end;

{ TCell }

constructor TCell.Create;
begin
  inherited;
  lstcand := TStringList.Create;
end;

destructor TCell.Destroy;
begin
  lstcand.Free;
  inherited;
end;

procedure TfMain.DeleteCandidate(strval: string; linha, coluna: integer);
var i, j, k, linsub, colsub : integer;
begin
  for i := 1 to 9 do
  begin
    k := table[linha, i].lstcand.IndexOf(strval);
    if k >= 0 then
      table[linha, i].lstcand.Delete(k);
  end;
  for i := 1 to 9 do
  begin
    k := table[i, coluna].lstcand.IndexOf(strval);
    if k >= 0 then
      table[i, coluna].lstcand.Delete(k);
  end;
  linsub := ((linha - 1) div 3 * 3) + 1;
  colsub := ((coluna - 1) div 3) * 3 + 1;
  for i := linsub to linsub + 2 do
    for j := colsub to colsub + 2 do
    begin
      k := table[i, j].lstcand.IndexOf(strval);
      if k >= 0 then
        table[i, j].lstcand.Delete(k);
    end;
  if chkdiag then
  begin
    if linha = coluna then
    begin
      for i := 1 to 9 do
      begin
        k := table[i, i].lstcand.IndexOf(strval);
        if k >= 0 then
          table[i, i].lstcand.Delete(k);
      end;
    end;
    if coluna + linha = 10 then
    begin
      for i := 1 to 9 do
      begin
        k := table[i, 10 - i].lstcand.IndexOf(strval);
        if k >= 0 then
          table[i, 10 - i].lstcand.Delete(k);
      end;
    end;
  end;
end;

procedure TfMain.CheckTable(showresult : boolean);
var i, j, k, l, m, n, p : integer;
    chklst : boolean;
begin
  chklst := true;
  for k := 1 to 9 do
  begin
    for p := 1 to 3 do
    begin
      case p of
        1: l := 2;
        2: l := 1;
        3: l := 3;
      end;
      n := 0;
      for i := (l - 1) * 3 + 1 to l * 3 do
      begin
        if ExisteNaLinha(lstcountry.Strings[k-1], i) then
          inc(n)
        else
          m := i;
      end;
      if n = 2 then
      begin
        for j := 1 to 9 do
        begin
          n := table[m, j].lstcand.IndexOf(lstcountry.Strings[k-1]);
          if (n >= 0) and not ExisteAlternativaLinha(lstcountry.strings[k-1], m, j) and
             (not chkdiag or not ExisteNaDiagonal(lstcountry.strings[k-1], m, j)) then
          begin
            table[m, j].str := lstcountry.strings[k-1];
            table[m, j].lstcand.Clear;
            if showresult then
            begin
              lstpasso.Add('Table[' +  IntTostr(m) + ', ' + IntToStr(j) + '] = ' + lstcountry.strings[k-1] + ' (já tinha nas outras linhas)');
              table[m, j].cmb.ItemIndex := k-1;
            end;
            DeleteCandidate(lstcountry.Strings[k-1], m, j);
            chklst := false;
          end;
        end;
      end;
    end;
    for p := 1 to 3 do
    begin
      case p of
        1: l := 2;
        2: l := 1;
        3: l := 3;
      end;
      n := 0;
      for j := (l - 1) * 3 + 1 to l * 3 do
      begin
        if ExisteNaColuna(lstcountry.Strings[k-1], j) then
          inc(n)
        else
          m := j;
      end;
      if n = 2 then
      begin
        for i := 1 to 9 do
        begin
          n := table[i, m].lstcand.IndexOf(lstcountry.Strings[k-1]);
          if (n >= 0) and not ExisteAlternativaColuna(lstcountry.strings[k-1], i, m) and
             (not chkdiag or not ExisteNaDiagonal(lstcountry.strings[k-1], i, m)) then
          begin
            table[i, m].str := lstcountry.strings[k-1];
            table[i, m].lstcand.Clear;
            if showresult then
            begin
              lstpasso.Add('Table[' + IntTostr(i) + ', ' + IntToStr(m) + '] = ' + lstcountry.strings[k-1] + ' (já tinha nas outras colunas)');
              table[i, m].cmb.ItemIndex := k-1;
            end;
            DeleteCandidate(lstcountry.Strings[k-1], i, m);
            chklst := false;
          end;
        end;
      end;
    end;
  end;
  if chklst then
    for i := 1 to 9 do
      for j := 1 to 9 do
      begin
        if table[i, j].lstcand.Count = 1 then
        begin
          k := lstcountry.IndexOf(table[i, j].lstcand.strings[0]);
          table[i, j].str := lstcountry.strings[k];
          table[i, j].lstcand.Clear;
          if showresult then
          begin
            lstpasso.Add('Table[' +  IntTostr(i) + ', ' + IntToStr(j) + '] = ' +  lstcountry.strings[k] + ' (única alternativa que sobrou)');
            table[i, j].cmb.ItemIndex := k;
          end;
          DeleteCandidate(lstcountry.Strings[k], i, j);
        end;
      end;
end;

function TfMain.ExisteNaLinha(strval: string; linha: integer): boolean;
var i : integer;
begin
  Result := false;
  for i := 1 to 9 do
    if table[linha, i].str = strval then
      Result := true;
end;

function TfMain.ExisteNaColuna(strval: string; coluna: integer): boolean;
var i : integer;
begin
  Result := false;
  for i := 1 to 9 do
    if table[i, coluna].str = strval then
      Result := true;
end;

function TfMain.ExisteNaDiagonal(strval: string; linha, coluna: integer): boolean;
var i : integer;
begin
  Result := false;
  if (linha = coluna) then
  begin
    for i := 1 to 9 do
      if table[i, i].str = strval then
        Result := true;
  end;
  if (linha + coluna = linha) then
  begin
    for i := 1 to 9 do
      if table[i, 10 - i].str = strval then
        Result := true;
  end;
end;

function TfMain.ExisteAlternativaColuna(strval: string; linha, coluna: integer): boolean;
var linsub, n, i : integer;
begin
  n := 0;
  linsub := ((linha - 1) div 3) * 3 + 1;
  for i := linsub to linsub + 2 do
  begin
    if table[i, coluna].lstcand.IndexOf(strval) >= 0 then
      inc(n);
  end;
  Result := n > 1;
end;

function TfMain.ExisteAlternativaLinha(strval: string; linha, coluna: integer): boolean;
var colsub, n, j : integer;
begin
  n := 0;
  colsub := ((coluna - 1) div 3) * 3 + 1;
  for j := colsub to colsub + 2 do
  begin
    if table[linha, j].lstcand.IndexOf(strval) >= 0 then
      inc(n);
  end;
  Result := n > 1;
end;

function TfMain.FindComponent(tag: integer): TComponent;
var i : integer;
begin
  Result := nil;
  for i := 0 to ComponentCount-1 do
    if Components[i].Tag = tag then
    begin
      Result := Components[i];
      exit;
    end;
end;

procedure TfMain.btnCheckClick(Sender: TObject);
var
  i, j, n : integer;
  done : boolean;
  cmb : TComboBox;
begin
  n := 0;
  repeat
    CheckTable(false);
    done := ChkDone;
    inc(n);
  until done or (n > 1000);
  for i := 1 to 9 do
    for j := 1 to 9 do
    begin
      cmb := table[i, j].cmb;
      if cmb.Enabled then
      begin
        if cmb.ItemIndex < 0 then
        begin
          cmb.Font.Color := clWindowText;
        end
        else
        begin
          if cmb.Text = table[i, j].str then
            cmb.Color := clLime
          else
          begin
            if table[i, j].str = '' then
              cmb.Color := clWindow
            else
              cmb.Color := clRed;
          end;
        end;
      end;
    end;
end;

procedure TfMain.ChangeColor(Sender: TObject);
begin
  TComboBox(Sender).Color := clWindow;
end;

end.