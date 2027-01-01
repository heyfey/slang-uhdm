module top;
  sub #(.P(5)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
