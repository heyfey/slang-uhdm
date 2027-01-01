module top;
  localparam N = 9223372036854775807;
  sub #(.P(N)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
