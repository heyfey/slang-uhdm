module top(output int o);
  localparam p = 2'b11 + 3'b101;
  assign o = p;
endmodule
