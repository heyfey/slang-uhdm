// task 848 grid A: kind var, escaped name \9num
module top(input logic i, output logic o);
  logic \9num ;
  always_comb \9num = i;
  assign o = \9num ;
endmodule
