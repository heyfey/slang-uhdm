// task 848 grid A: kind typedef, escaped name \a[0]
module top(input logic i, output logic o);
  typedef logic [1:0] \a[0] ;
  \a[0] v;
  assign v = {i, i};
  assign o = v[0];
endmodule
