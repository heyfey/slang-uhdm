package p;
  function automatic int c (int x); return q::f(x); endfunction
endpackage
`include "q.svh"
module top(input int a, output int z);
  assign z = a;
endmodule
