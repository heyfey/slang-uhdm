`define P_x my_px
`define N `P``_x
`define S(x) `"x`"
module top;
  initial $display(`S(`N));
endmodule
