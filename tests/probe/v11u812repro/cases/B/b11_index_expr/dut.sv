module top(output int o [3]);
  localparam bit [2:0] m = 3'b100;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[2-i] + m[2-i];
    assign o[i] = p;
  end
endmodule
