module top(output int o);
  localparam p = 4'(2'b11 + 2'b01);
  assign o = p;
endmodule
