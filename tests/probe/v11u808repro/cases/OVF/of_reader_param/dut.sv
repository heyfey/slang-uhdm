module top(output int o);
  localparam p = 2'b11 + 2'b01;
  localparam q = p * 2;
  assign o = q;
endmodule
