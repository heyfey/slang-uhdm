package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int c (int x); case (f(x)) 4: return 1; default: return 0; endcase endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
