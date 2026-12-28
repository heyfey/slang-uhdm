// task 848 grid A: kind var, escaped name \a[0]
module top(input logic i, output logic o);
  logic \a[0] ;
  always_comb \a[0] = i;
  assign o = \a[0] ;
endmodule
