package pk;
  function automatic int f(input logic c, input int a);
    f = a;
    do begin int t; t = a + 3; f = t; end while (0);
  endfunction
endpackage
module m1(input logic c, input int a, output int o); import pk::*; assign o = f(c, a); endmodule
module top(input logic c, input int a, output int o, output int q);
  m1 u(c, a, o);
  assign q = pk::f(c, a);
endmodule
