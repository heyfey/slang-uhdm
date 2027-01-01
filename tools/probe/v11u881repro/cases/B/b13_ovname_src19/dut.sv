module top;
  localparam [63:0] N = 1234567890123456789;
  sub #(.P(N)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
