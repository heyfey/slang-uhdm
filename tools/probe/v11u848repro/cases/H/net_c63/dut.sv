// v848 held-out grid H: net named by the escaped identifier text `std`
module top(input logic i, output logic o);
  wire \std ;
  assign \std = i;
  assign o = \std ;
endmodule
