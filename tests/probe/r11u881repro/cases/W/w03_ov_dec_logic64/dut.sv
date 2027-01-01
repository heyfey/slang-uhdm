module top;
  sub #(.P(5)) u();
endmodule

module sub;
  parameter logic [63:0] P = 64'h0;
endmodule
