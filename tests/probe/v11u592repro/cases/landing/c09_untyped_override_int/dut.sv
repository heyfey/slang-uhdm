module sub #(parameter R = 1) ();
  int x;
  initial x = R;
endmodule
module top;
  sub #(.R(7)) a();
endmodule
