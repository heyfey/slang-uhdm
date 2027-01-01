module top;
  localparam N = 0922337203685477580;
  sub #(.P(N)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
