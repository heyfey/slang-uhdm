module top(output int o);
  localparam p = 4'h2 * 4'h3;
  assign o = p;
endmodule
