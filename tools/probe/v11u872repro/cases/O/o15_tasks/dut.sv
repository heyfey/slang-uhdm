module top;
  function automatic int f1(); return 1; endfunction
`include "f.vh"
  function automatic int f3(); return 3; endfunction
  int r;
  initial r = f1() + f2() + f3();
endmodule
