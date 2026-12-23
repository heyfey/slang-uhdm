package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
program prg;
  int x;
  initial begin
    import p::*;
    x = f();
  end
endprogram
