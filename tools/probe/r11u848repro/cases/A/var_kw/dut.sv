// task 848 grid A: kind var, escaped name \int
module top(input logic i, output logic o);
  logic \int ;
  always_comb \int = i;
  assign o = \int ;
endmodule
