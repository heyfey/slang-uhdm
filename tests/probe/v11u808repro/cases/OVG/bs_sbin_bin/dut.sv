module top(output int o);
  localparam p = 2'sb11 + 2'b01;
  assign o = p;
endmodule
