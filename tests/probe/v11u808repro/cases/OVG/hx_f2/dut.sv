module top(output int o);
  localparam p = 8'h0F + 8'h01;
  assign o = p;
endmodule
