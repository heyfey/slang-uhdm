module top;
  localparam Q = 72'h7;
  sub #(.P(Q)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
