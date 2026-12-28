// task 848 grid A: kind typedef, escaped name \9num
module top(input logic i, output logic o);
  typedef logic [1:0] \9num ;
  \9num v;
  assign v = {i, i};
  assign o = v[0];
endmodule
