module sub #(parameter R = 1) ();
  real x;
  initial x = R;
endmodule
module top;
  sub #(.R(4.0)) a();
  sub #(.R(2)) b();
  sub c();
endmodule
