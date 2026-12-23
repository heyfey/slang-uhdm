package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic logic [31:0] c (int x); return {f(x)}; endfunction
endpackage
module top; logic [31:0] r; initial r = p::c(1); endmodule
