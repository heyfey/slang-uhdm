module c(output o, input i); assign o = i; endmodule

module m(input a, output z, output y);
  assign i = a;
  c u1(.o(z), .i);
  buf g2(y, i);
endmodule
