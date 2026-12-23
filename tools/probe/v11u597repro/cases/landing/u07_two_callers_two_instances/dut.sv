module sub(input logic c, input int a, output int o, output int p);
  function automatic int f(input logic c, input int a);
    f = a;
    if (c) begin int t; t = a * 2; f = t; end
  endfunction
  always_comb o = f(c, a);
  always_comb p = f(!c, a);
endmodule
module top(input logic c, input int a, output int o1, p1, o2, p2);
  sub s1(c, a, o1, p1);
  sub s2(c, a, o2, p2);
endmodule
