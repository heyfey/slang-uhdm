module top();
  logic [15:0] w;
  logic [15:0] r;
  initial r = (w /= 16'd3) - 1;
endmodule
