`define P_ my_p_
`define N `P``_x
`define S(x) `"x`"
module top;
  initial $display(`S(`N));
endmodule
