module top(output int o);
  localparam p = 2'b1x + 2'b01;
  assign o = p;
endmodule
