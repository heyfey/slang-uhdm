module top;
  sub #(.P(9223372036854775808)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
