`define D(p) wire ``p``_w = 1'b0; \
  wire ``p``_v = 1'b1;
module m;
  `D(x)
  wire tail_w = 1'b0;
endmodule
