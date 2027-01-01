module top;
  localparam Q = 7;
  sub #(.P(Q)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
