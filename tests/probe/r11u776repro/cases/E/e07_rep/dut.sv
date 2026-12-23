package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic logic [63:0] c (int x); return {2{f(x)}}; endfunction
endpackage
module top; logic [63:0] r; initial r = p::c(1); endmodule
