// task 848 grid A: kind typedef, escaped name \abc
module top(input logic i, output logic o);
  typedef logic [1:0] \abc ;
  \abc v;
  assign v = {i, i};
  assign o = v[0];
endmodule
