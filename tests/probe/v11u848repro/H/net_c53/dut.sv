// v848 held-out grid H: net named by the escaped identifier text `a#(())`
module top(input logic i, output logic o);
  wire \a#(()) ;
  assign \a#(()) = i;
  assign o = \a#(()) ;
endmodule
