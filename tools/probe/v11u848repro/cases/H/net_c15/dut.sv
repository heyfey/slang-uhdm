// v848 held-out grid H: net named by the escaped identifier text `super`
module top(input logic i, output logic o);
  wire \super ;
  assign \super = i;
  assign o = \super ;
endmodule
