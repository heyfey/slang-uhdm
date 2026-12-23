package p;
  function automatic int f(int a, int b = 2); return a + b; endfunction
endpackage
module top(output int o);
  assign o = p::f(1);
endmodule
