module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  c u1(.o(z), .i(a & n));
  c u2(.o(n), .i(a));
endmodule
