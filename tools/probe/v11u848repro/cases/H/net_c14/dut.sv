// v848 held-out grid H: net named by the escaped identifier text `local`
module top(input logic i, output logic o);
  wire \local ;
  assign \local = i;
  assign o = \local ;
endmodule
