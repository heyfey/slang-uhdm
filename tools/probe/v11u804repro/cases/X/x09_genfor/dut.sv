module top;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam P = 8'd3 << 4;
  end
endmodule
