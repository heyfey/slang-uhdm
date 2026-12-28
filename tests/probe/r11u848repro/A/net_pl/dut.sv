// task 848 grid A: kind net, escaped name \abc
module top(input logic i, output logic o);
  wire \abc ;
  assign \abc = i;
  assign o = \abc ;
endmodule
