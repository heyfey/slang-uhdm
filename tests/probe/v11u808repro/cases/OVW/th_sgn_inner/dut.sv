module top(output int o);
  localparam p = (2'sb10 + 2'b01) + 2'b01;
  assign o = p;
endmodule
