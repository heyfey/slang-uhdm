module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  c u(.o(n), .i(a));
  assign z = a;
endmodule
