module top(output int o);
  localparam p = (2'b01 - 2'b00) + 2'b11;
  assign o = p;
endmodule
