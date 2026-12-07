module top(output int o);
  localparam logic [63:0] A = 64'd5, B = 64'd3;
  localparam logic [63:0] P = A !== B;
  assign o = P;
endmodule
