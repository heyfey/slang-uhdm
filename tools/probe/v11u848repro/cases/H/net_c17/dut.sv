// v848 held-out grid H: net named by the escaped identifier text `new`
module top(input logic i, output logic o);
  wire \new ;
  assign \new = i;
  assign o = \new ;
endmodule
