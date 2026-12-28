// v848 held-out grid H: net named by the escaped identifier text `a[\b]`
module top(input logic i, output logic o);
  wire \a[\b] ;
  assign \a[\b] = i;
  assign o = \a[\b] ;
endmodule
