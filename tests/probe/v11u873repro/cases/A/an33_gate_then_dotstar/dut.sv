module c(output o, input i); assign o = i; endmodule

module m(input a, output o, output y);
  assign i = a;
  buf g2(y, i);
  c u1(.*);
endmodule
