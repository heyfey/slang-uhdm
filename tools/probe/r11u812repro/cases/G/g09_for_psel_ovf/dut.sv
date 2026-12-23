module top(output int o [3]);
  localparam bit [3:0] m = 4'b1111;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[1:0] + 2'b01;
    assign o[i] = p;
  end
endmodule
