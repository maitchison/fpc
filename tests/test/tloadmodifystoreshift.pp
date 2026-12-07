{ %OPT=-O2 -OoUSELOADMODIFYSTORE }
{ %CPU=i386 }

program tloadmodifystoreshift;

{$mode delphi}

type
  pWord = ^word;
  pDword = ^dword;
  tBits = object
    buffer: pDword;
    function readBits(bits: byte): word; inline;
    procedure readValues(pData: pWord; n: dword; bits: byte);
  end;

function tBits.readBits(bits: byte): word;
begin
  result := buffer^ and ((1 shl bits) - 1);
  buffer^ := buffer^ shr bits;
end;

procedure tBits.readValues(pData: pWord; n: dword; bits: byte);
var
  i: integer;
begin
  for i := 0 to n - 1 do begin pData^ := readBits(bits); inc(pData); end;
end;

var
  state: tBits;
  value: word;
  storage: dword;

begin
  state.buffer := @storage;
  state.buffer^ := 5579;
  state.readValues(@value, 1, 7);
  writeln(value, ' ', state.buffer^);
  if value <> 75 then
    halt(1);
  if state.buffer^ <> 43 then
    halt(2);
end.
