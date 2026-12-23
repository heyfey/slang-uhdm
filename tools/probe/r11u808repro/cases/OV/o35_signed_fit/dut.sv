module top(output int o);
  localparam p = 2'sb10 + 2'sb01;
  assign o = p;
endmodule
