module sub(input a, output b);
endmodule
`default_nettype tri0
module top;
  sub u0(.a(n0), .b(m0));
endmodule
`default_nettype wire
