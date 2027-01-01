`define D(p) wire ``p``_w = 1'b0;
`define U `D(x)
module m;
  `U
  wire tail_w = 1'b0;
endmodule
