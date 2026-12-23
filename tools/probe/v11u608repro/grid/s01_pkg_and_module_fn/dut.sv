package p;
  function automatic int f(int x); return x + 1; endfunction
endpackage
module top (output int o1, o2);
  import p::*;
  function automatic int g(int x); return x + 2; endfunction
  assign o1 = f(1);
  assign o2 = g(1) + p::f(2);
endmodule
