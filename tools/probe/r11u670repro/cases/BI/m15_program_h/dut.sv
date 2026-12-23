package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
program prg;
  int x;
  import p::*;
  initial begin
    x = f();
  end
endprogram
