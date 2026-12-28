// task 848 grid A: kind typedef, escaped name \$10
module top(input logic i, output logic o);
  typedef logic [1:0] \$10 ;
  \$10 v;
  assign v = {i, i};
  assign o = v[0];
endmodule
