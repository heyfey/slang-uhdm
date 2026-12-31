// landing 875 z03: variables initialised from a real parameter, one instance overridden
module sub ();
  parameter real R = 2.5;
  parameter real W = 100.0;
  parameter integer N = 7;
  real r = R;
  realtime t = W;
  real n = N;
  integer i = N;
endmodule
module top ();
  sub a ();
  sub #(.R(-0.25), .W(3.0)) b ();
endmodule
