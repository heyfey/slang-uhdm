`define W(n) wire n = 1'b0;
`define D(p) `W(``p``_w)
module m;
  `D(x)
  wire tail_w = 1'b0;
endmodule
