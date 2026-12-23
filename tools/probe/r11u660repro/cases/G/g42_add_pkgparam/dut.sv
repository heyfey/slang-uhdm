package p; parameter int P = 1; endpackage
module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(p::P, 3);
endmodule
