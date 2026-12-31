module sub;
  parameter integer Q = 3;
  parameter integer S = 007;
endmodule
module top;
  sub u();
  defparam u.Q = 007;
  sub v();
  defparam v.S = 5;
endmodule
