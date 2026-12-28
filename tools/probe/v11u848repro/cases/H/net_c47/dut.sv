// v848 held-out grid H: net named by the escaped identifier text `a[0]::`
module top(input logic i, output logic o);
  wire \a[0]:: ;
  assign \a[0]:: = i;
  assign o = \a[0]:: ;
endmodule
