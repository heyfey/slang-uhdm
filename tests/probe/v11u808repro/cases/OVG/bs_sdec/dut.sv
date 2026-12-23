module top(output int o);
  localparam p = 2'sd1 + 2'sd1;
  assign o = p;
endmodule
