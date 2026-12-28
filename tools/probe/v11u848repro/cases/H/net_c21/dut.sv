// v848 held-out grid H: net named by the escaped identifier text `::`
module top(input logic i, output logic o);
  wire \:: ;
  assign \:: = i;
  assign o = \:: ;
endmodule
