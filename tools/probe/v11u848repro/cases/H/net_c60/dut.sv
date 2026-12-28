// v848 held-out grid H: net named by the escaped identifier text `a[i]`
module top(input logic i, output logic o);
  wire \a[i] ;
  assign \a[i] = i;
  assign o = \a[i] ;
endmodule
