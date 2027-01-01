`define STRINGIFY(x) `"x`"
module top;
  initial $display({`STRINGIFY(`NOT_DEFINED_MACRO), "/x"});
endmodule
