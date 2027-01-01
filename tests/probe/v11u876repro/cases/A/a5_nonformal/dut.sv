`define D(p) wire ``foo_w = p;
module m;
  `D(1'b0)
  wire tail_w = 1'b0;
endmodule
