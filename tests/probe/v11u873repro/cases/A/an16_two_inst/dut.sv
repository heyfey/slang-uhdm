module c(output o, input i); assign o = i; endmodule

module m(input a, output z, output y);
  assign n = a;
  c u1(.o(z), .i(n));
  c u2(.o(y), .i(n));
endmodule
module top; logic a; wire z, y; m x1(a, z, y); m x2(a, z, y); endmodule
