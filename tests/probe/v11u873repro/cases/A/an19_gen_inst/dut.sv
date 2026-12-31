module c(output o, input i); assign o = i; endmodule

module m(input a, output [2:0] z);
  for (genvar i = 0; i < 3; i++) begin : g
    assign n = a;
    buf b1(z[i], n);
  end
endmodule
