module top;
  sub #(.P(18446744073709551616)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
