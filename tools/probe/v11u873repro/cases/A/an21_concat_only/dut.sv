module c(output o, input i); assign o = i; endmodule

module m(input a, output z);
  assign n = a;
  c u1(.o(z), .i({n, a}));
endmodule
