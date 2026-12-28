// v848 held-out grid H: net named by the escaped identifier text `$root`
module top(input logic i, output logic o);
  wire \$root ;
  assign \$root = i;
  assign o = \$root ;
endmodule
