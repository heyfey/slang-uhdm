module top(output int o);
  localparam p = (2'b11 + 2'b01) ? 2'b01 : 2'b10;
  assign o = p;
endmodule
