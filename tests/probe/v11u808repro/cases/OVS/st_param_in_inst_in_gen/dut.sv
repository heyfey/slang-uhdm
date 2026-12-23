module sub(output int o);
  localparam p = 2'b11 + 2'b01;
  assign o = p;
endmodule
module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(o[i]);
  end
endmodule
