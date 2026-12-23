module top(output int o);
  localparam p = 2'sb01 + 2'sb00;
  assign o = p;
endmodule
