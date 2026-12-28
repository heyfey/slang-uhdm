// v848 held-out grid H: net named by the escaped identifier text `$display`
module top(input logic i, output logic o);
  wire \$display ;
  assign \$display = i;
  assign o = \$display ;
endmodule
