// v848 held-out grid H: net named by the escaped identifier text `this`
module top(input logic i, output logic o);
  wire \this ;
  assign \this = i;
  assign o = \this ;
endmodule
