module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  assign b = 1'b1;
  c u(.o(z), .i(a & b));
endmodule
