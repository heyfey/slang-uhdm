module c(output o, input i);
  assign o = i;
endmodule
module m(input a, input en, output z);
  assign b = 1'b1;
  bufif1 g(z, b, en);
endmodule
