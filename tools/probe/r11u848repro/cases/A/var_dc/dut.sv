// task 848 grid A: kind var, escaped name \a::b
module top(input logic i, output logic o);
  logic \a::b ;
  always_comb \a::b = i;
  assign o = \a::b ;
endmodule
