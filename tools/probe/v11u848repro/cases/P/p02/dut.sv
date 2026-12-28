// v848 grid P: a net \a[0]  beside an array a
module top(input logic i, output logic o, output logic o2);
  logic a [2];
  assign a[0] = i;
  assign a[1] = ~i;
  wire \a[0] ;
  assign \a[0] = ~i;
  assign o = \a[0] ;
  assign o2 = a[0];
endmodule
