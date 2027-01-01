module top;
  sub #(.P('0)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
