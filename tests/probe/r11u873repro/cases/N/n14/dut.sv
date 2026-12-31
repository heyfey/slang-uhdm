module c(output o, input i);
  assign o = i;
endmodule
module m(input a, input en, output reg z);
  rnmos s(n, a, en);
  initial if (n) z = 1'b1;
endmodule
