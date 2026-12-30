module top(output o);
  enum logic [6:0] { E = 7'h33 } v;
  wire b = E[0];
  assign o = b;
endmodule
