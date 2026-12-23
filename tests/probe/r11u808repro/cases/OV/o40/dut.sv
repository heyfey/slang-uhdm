module top(output int o);
  localparam p = 64'o1777777777777777777777 + 64'o1;
  assign o = p;
endmodule
