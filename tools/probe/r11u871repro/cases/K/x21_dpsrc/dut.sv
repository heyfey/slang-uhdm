module m;
  parameter A = 4;
  parameter W = 5;
  localparam B = (A > 5) ? A : 3;
  localparam C = A;
  localparam D = W;
  localparam E = (A > 5) ? W : 3;
endmodule
module top;
  m u();
  defparam u.A = 6;
  m v();
  defparam v.A = 6'd7;
endmodule
