// v848 held-out grid H: net named by the escaped identifier text `$unit`
module top(input logic i, output logic o);
  wire \$unit ;
  assign \$unit = i;
  assign o = \$unit ;
endmodule
