module top(output int o);
  localparam p = (1'b1 + 1'b0) | 1'b0;
  assign o = p;
endmodule
