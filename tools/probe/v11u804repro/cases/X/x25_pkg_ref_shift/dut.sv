package pk;
  localparam A = 8'd3;
endpackage
module top;
  localparam P = pk::A << 4;
endmodule
