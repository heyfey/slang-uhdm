module top(output int o);
  localparam p = 63'o777777777777777777777 + 63'o1;
  assign o = p;
endmodule
