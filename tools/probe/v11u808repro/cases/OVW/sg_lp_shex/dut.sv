module top(output int o);
  localparam a = 4'shF;
  localparam p = a + 4'h1;
  assign o = p;
endmodule
