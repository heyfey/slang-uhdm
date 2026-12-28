// v848 held-out grid H: net named by the escaped identifier text `$unit::a`
module top(input logic i, output logic o);
  wire \$unit::a ;
  assign \$unit::a = i;
  assign o = \$unit::a ;
endmodule
