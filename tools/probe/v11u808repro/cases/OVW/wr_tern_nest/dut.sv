module top(output int o);
  localparam p = 1'b1 ? (1'b1 ? (2'b11 + 2'b01) : 2'b00) : 2'b00;
  assign o = p;
endmodule
