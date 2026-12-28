// v848 held-out grid H: net named by the escaped identifier text `a#(.x)`
module top(input logic i, output logic o);
  wire \a#(.x) ;
  assign \a#(.x) = i;
  assign o = \a#(.x) ;
endmodule
