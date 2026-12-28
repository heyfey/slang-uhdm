// task 848 grid A: kind typedef, escaped name \a::b
module top(input logic i, output logic o);
  typedef logic [1:0] \a::b ;
  \a::b v;
  assign v = {i, i};
  assign o = v[0];
endmodule
