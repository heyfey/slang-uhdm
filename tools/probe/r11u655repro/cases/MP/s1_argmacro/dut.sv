`define P my_p_
`define S(x) `"x`"
module top;
  initial $display(`S(`P));
endmodule
