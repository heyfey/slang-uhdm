module top;
  defparam u0.P = 0;
  defparam u1.P = 5;
  defparam u2.P = 256'h000012300000000000000000000000000000000000000000000000000000cdef;
  defparam u3.P = 256'b101;
  defparam u4.P = 'h5;
  defparam u5.P = 256'd5;
  defparam u6.P = 64'h5;
  defparam u7.P = 256'h5;
  sub u0();
  sub u1();
  sub u2();
  sub u3();
  sub u4();
  sub u5();
  sub u6();
  sub u7();
endmodule

module sub;
  parameter logic [255:0] P = 256'h0;
endmodule
