`define H(a) hh a
`define S(x) `"x`"
module top;
  initial $display(`S(`H(1)));
endmodule
