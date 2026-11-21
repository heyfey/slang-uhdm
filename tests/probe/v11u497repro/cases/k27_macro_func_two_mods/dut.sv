`define FDEF function automatic int f(int x); int t; t = 5; return t + x; endfunction
module ma(input int a, output int y);
  `FDEF
  assign y = f(a);
endmodule
module mb(input int a, output int y);
  `FDEF
  always_comb y = f(a);
endmodule
module dut(input int a, output int y1, output int y2);
  ma ia(.a(a), .y(y1));
  mb ib(.a(a), .y(y2));
endmodule
