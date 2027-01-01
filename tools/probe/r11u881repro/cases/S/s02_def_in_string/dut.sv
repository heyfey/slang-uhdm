`define STRINGIFY(x) `"x`"
`define DEFINED_MACRO abc
module top;
  initial $display({`STRINGIFY(`DEFINED_MACRO), "/x"});
endmodule
