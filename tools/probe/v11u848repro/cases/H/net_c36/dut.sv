// v848 held-out grid H: net named by the escaped identifier text `a[0]#(1)`
module top(input logic i, output logic o);
  wire \a[0]#(1) ;
  assign \a[0]#(1) = i;
  assign o = \a[0]#(1) ;
endmodule
