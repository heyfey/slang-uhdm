`define S(x) `"x`"
module top;
  initial $display(`S(`NOPE));
endmodule
