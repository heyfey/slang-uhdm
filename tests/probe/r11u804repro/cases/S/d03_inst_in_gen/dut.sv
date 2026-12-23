module m;
  localparam P = 8'd3 << 4;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
endmodule
