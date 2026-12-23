module m(input a, logic signed [3:0] b, c, output o);
  assign o = a ^ b[0] ^ c[0];
endmodule
