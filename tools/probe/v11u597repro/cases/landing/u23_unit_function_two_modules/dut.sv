function automatic int uf(input logic c, input int a);
  uf = a;
  if (c) begin int t; t = a + 9; uf = t; end
endfunction
module m1(input logic c, input int a, output int o); assign o = uf(c, a); endmodule
module top(input logic c, input int a, output int o, output int q);
  m1 u(c, a, o);
  assign q = uf(!c, a);
endmodule
