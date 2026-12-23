module top(output int o);
  localparam p = 4'h1 - 4'h2;
  assign o = p;
endmodule
