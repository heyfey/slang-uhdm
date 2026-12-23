module top(output int o [3]);
  localparam bit [2:0] m = 3'b110;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam p = m[i] + m[i+1];
    assign o[i] = p;
  end
endmodule
