module top(output int o);
  localparam p = 1'b1 ? (2'b10 + 2'b01) : 2'b00;
  assign o = p;
endmodule
