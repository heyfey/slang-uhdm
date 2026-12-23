module top(output int o [4]);
  localparam bit [3:0] m = 4'h8;
  for (genvar i = 0; i < 4; i++) begin : g
    localparam p = m[i] + m[i];
    assign o[i] = p;
  end
endmodule
