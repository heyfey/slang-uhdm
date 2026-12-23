module m(input wire a, logic [1:0] b, output o);
  assign o = a & b[0];
endmodule
