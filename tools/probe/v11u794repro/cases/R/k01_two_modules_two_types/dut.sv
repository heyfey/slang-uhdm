module c(input a, output b);
  assign b = a;
endmodule
`default_nettype wand
module m1;
  c u(.a(x), .b(y));
endmodule
`default_nettype tri0
module m2;
  c u(.a(x), .b(y));
  assign z = 1'b1;
endmodule
`resetall
module top;
  m1 a();
  m2 b();
  c u(.a(x), .b(y));
endmodule
