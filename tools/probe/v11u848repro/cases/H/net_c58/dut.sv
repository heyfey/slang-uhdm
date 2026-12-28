// v848 held-out grid H: net named by the escaped identifier text `a::b::c`
module top(input logic i, output logic o);
  wire \a::b::c ;
  assign \a::b::c = i;
  assign o = \a::b::c ;
endmodule
