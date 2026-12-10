package p;
  function automatic int f(int a, int b); return a - b; endfunction
endpackage
module top(output int o);
  assign o = p::f(5, 3);
endmodule
