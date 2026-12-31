module c(output o, input i); assign o = i; endmodule

module m(input a, output z, output y);
  assign n = a;
  c u1(.o(z), .i(n));
  unk u2(.y(y), .a(a));
endmodule
