module top(.a({c, b}), o);
  output o;
  input c;
  input b;
  assign o = b ^ c;
endmodule
