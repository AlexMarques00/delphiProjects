unit writtenNumbers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Spin, Grids, Buttons, Mask;

type                
  TfMain = class(TForm)
    Label1: TLabel;
    mResult: TMemo;
    Button1: TButton;
    edA: TMaskEdit;
    procedure Button1Click(Sender: TObject);
  private
  public
    { Public declarations }
  end;

var
  fMain: TfMain;

implementation

{$R *.dfm}
const
  unidade : array [0..9] of string = ('zero', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine');
  teens : array [0..9] of string = ('ten', 'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen', 'sixteen', 'seventeen', 'eighteen', 'nineteen');
  dezenas : array [2..9] of string = ('twenty', 'thirty', 'forty', 'fifty', 'sixty', 'seventy', 'eighty', 'ninety');
  grupos : array [1..5] of string = ('trillion', 'billion', 'million', 'thousand', '');

procedure TfMain.Button1Click(Sender: TObject);
var a : longint;
    i, j : integer;
    s, st : string;
    parts : array [1..5] of string;
begin
  a := StrToInt64(trim(edA.Text));
  mResult.Clear;
  st := trim(edA.Text);
  while length(st) < 15 do
    st := '0' + st;
  j := 1;
  for i := 1 to 5 do
  begin
    parts[i] := copy(st, j, 3);
    j := j + 3;
  end;
(*
  s := '';
  for i := 1 to 5 do
    s := s + Format('parts[%d] = "%s" ', [i, parts[i]]);
  mResult.Lines.Add(s);
*)
  if a = 0 then
    s := unidade[a]
  else
  begin
    s := '';
    for i := 1 to 5 do
    begin
      if parts[i] <> '000' then
      begin
        if parts[i][1] <> '0' then
          s := s + ' ' + unidade[StrToInt(parts[i][1])] + ' hundred';
        if parts[i][2] > '1' then
        begin
          s := s + ' ' + dezenas[StrToInt(parts[i][2])];
          if parts[i][3] > '0' then
            s := s + '-' + unidade[StrToInt(parts[i][3])];
        end
        else
          if parts[i][2] = '1' then
            s := s + ' ' + teens[StrToInt(copy(parts[i], 2, 2)) - 10]
          else
            if parts[i][3] > '0' then
              s := s + ' ' + unidade[StrToInt(parts[i][3])];
        s := s + ' ' + grupos[i];
      end;
    end;
  end;
  mResult.Lines.Add(trim(s));
end;

end.
