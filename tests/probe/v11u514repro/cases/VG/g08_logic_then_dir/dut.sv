module m(logic a, logic [1:0] b, input c, output o);
  assign o = a & b[0] & c;
endmodule
