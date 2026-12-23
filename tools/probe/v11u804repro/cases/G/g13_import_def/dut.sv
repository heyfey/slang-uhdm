package pk;
  localparam P = 8'd3 << 4;
endpackage
module top;
  import pk::P;
  localparam Q = P + 0;
endmodule
