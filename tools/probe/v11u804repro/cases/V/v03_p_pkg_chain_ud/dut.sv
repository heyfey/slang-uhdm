package pk;
  localparam X = 'd3;
endpackage
module top;
  localparam B = pk::X;
  localparam P = B << 4;
endmodule
