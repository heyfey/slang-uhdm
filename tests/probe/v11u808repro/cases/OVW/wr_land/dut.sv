module top(output int o);
  localparam p = (2'b11 + 2'b01) && 1'b1;
  assign o = p;
endmodule
