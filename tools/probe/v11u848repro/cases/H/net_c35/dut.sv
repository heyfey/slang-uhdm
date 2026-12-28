// v848 held-out grid H: net named by the escaped identifier text `a#(1)`
module top(input logic i, output logic o);
  wire \a#(1) ;
  assign \a#(1) = i;
  assign o = \a#(1) ;
endmodule
