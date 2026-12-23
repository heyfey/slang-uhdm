module sub #(parameter type T = logic [3:0]) ();
  T a;
  assign a = '0;
endmodule
module top;
  typedef logic [7:0] T;
  T b;
  sub #(.T(T)) s();
  sub s2();
  assign b = 8'h1;
endmodule
