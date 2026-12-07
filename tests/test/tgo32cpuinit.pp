{ %target=go32v2 }
program tgo32cpuinit;

uses cpu;

begin
  if has_mmx_support <> MMXSupport then
    halt(1);
  if has_sse_support then
    halt(2);
end.
