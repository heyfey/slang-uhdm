module top(output int o [3]);
  localparam bit [2:0] m = {3{1'b1}};
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[i];
    assign o[i] = p;
  end
endmodule
