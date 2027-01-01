module top;
  localparam [63:0] N = 12345678901234567890;
  sub #(.P(N)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
