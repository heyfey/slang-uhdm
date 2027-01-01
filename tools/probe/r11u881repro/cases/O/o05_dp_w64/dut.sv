module top;
  localparam Q = 64'h5;
  localparam R = 7;
  defparam u0.P = 0;
  defparam u1.P = 5;
  defparam u2.P = 64'h5;
  defparam u3.P = 64'b101;
  defparam u4.P = 'h5;
  defparam u5.P = 64'd5;
  defparam u6.P = Q;
  defparam u7.P = R;
  defparam u8.P = 8'hA5;
  defparam u9.P = 3 + 4;
  sub u0();
  sub u1();
  sub u2();
  sub u3();
  sub u4();
  sub u5();
  sub u6();
  sub u7();
  sub u8();
  sub u9();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
