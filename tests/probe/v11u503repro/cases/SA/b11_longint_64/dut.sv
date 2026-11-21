module top(output longint o);
  parameter longint P = 64'h8000_0000_0000_0000;
  assign o = P;
endmodule
