package pk;
  localparam P = 8'd3 << 4;
endpackage
module top;
  localparam Q = pk::P;
endmodule
