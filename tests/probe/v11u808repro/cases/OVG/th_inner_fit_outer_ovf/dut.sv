module top(output int o);
  localparam p = (2'b10 + 2'b01) + 2'b01;
  assign o = p;
endmodule
