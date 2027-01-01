module top;
  defparam u0.P = 72'h5;
  defparam u1.P = 65'h5;
  defparam u2.Q = 72'h5;
  defparam u3.R = 72'h5;
  defparam u4.P = 64'h5;
  sub u0();
  sub u1();
  sub u2();
  sub u3();
  sub u4();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
  parameter [7:0] Q = 8'h0;
  parameter R = 0;
endmodule
