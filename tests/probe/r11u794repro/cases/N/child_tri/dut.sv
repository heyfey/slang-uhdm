module sub(input a, output b);
endmodule
`default_nettype wor
module mid(input x);
  sub u0(.a(x), .b(m0));
endmodule
`default_nettype wire
module top;
  mid c0(.x(1'b0));
  mid c1(.x(1'b1));
endmodule
