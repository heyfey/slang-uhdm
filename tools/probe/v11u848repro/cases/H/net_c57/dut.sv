// v848 held-out grid H: net named by the escaped identifier text `a[0].b`
module top(input logic i, output logic o);
  wire \a[0].b ;
  assign \a[0].b = i;
  assign o = \a[0].b ;
endmodule
