module top(output [63:0] o);
  localparam A = 8'd3;
  assign o = A << 4;
endmodule
