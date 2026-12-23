module sub;
  parameter real R = 2;
  parameter realtime T = 3;
  real x;
  initial x = R + T;
endmodule
module top;
  sub #(.R(8), .T(20)) a();
endmodule
