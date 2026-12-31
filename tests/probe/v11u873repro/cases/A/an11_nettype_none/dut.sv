module m(input a, output z, output y);
  assign n = a;
  buf g1(z, n);
  buf g2(y, n);
endmodule
`default_nettype none
module k(input wire a, output wire z);
  assign z = a;
endmodule
`default_nettype wire
