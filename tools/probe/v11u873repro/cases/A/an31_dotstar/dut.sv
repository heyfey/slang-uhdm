module c(output o, input i); assign o = i; endmodule

module m(input a, output o, output y);
  assign i = a;
  c u1(.*);
  buf g2(y, i);
endmodule
