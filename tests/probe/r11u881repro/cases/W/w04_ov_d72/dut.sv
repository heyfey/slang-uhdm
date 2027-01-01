module top;
  sub #(.P(72'd5)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
