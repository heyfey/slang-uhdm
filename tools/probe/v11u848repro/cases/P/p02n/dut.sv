// v848 grid P: control of p02 without the array a
module top(input logic i, output logic o);
  wire \a[0] ;
  assign \a[0] = ~i;
  assign o = \a[0] ;
endmodule
