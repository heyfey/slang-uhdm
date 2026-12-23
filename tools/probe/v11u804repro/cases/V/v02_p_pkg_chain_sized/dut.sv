package pk;
  localparam X = 8'd3;
endpackage
module top;
  localparam B = pk::X;
  localparam P = B << 4;
endmodule
