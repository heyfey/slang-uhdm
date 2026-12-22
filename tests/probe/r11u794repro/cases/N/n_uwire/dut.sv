module sub(input a, output b);
endmodule
`default_nettype uwire
module top;
  sub u0(.a(n0), .b(m0));
endmodule
`default_nettype wire
