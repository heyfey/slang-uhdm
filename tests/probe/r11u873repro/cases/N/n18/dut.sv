module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z, output y);
  assign b = 1'b1;
  c u(.o(y), .i(b));
  and g(z, a, b);
endmodule
