module top(output int o);
  localparam int WIDTH = 5, DEPTH = 3;
  localparam int CFG_EN = WIDTH -> DEPTH;
  assign o = CFG_EN;
endmodule
