package p;
  function automatic int f (int a, string b = "ab"); return a + b.len(); endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
