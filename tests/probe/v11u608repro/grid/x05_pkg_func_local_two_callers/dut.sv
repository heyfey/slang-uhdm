package p;
  function automatic int f(int x); int t; t = x * 3; return t; endfunction
endpackage
module a (output int o); assign o = p::f(1); endmodule
module b (output int o); assign o = p::f(2); endmodule
module top (output int x, y); a u(.o(x)); b v(.o(y)); endmodule
