{ %target=go32v2 }
program tgetmeminfo;

uses go32;

var
  info: tmeminfo;
begin
  if not get_meminfo(info) then
    halt(1);
end.
