module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  if (1) begin : g
    assign b = 1'b1;
    or o1(z, a, b);
  end
endmodule
