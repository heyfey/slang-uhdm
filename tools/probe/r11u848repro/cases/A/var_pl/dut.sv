// task 848 grid A: kind var, escaped name \abc
module top(input logic i, output logic o);
  logic \abc ;
  always_comb \abc = i;
  assign o = \abc ;
endmodule
