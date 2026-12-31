module c(output o, input i);
  assign o = i;
endmodule
module m(input a, input en, output z);
  rnmos s(n, a, en);
  assign z = a;
endmodule
