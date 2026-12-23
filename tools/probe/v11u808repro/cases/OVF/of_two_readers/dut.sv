module top(output int o, o2);
  localparam p = 2'b11 + 2'b01;
  assign o = p;
  assign o2 = p + 1;
endmodule
