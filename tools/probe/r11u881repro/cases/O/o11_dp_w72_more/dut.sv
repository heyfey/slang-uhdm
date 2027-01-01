module top;
  defparam u10.P = '1;
  defparam u11.P = 4294967296;
  defparam u12.P = '0;
  defparam u13.P = 72'hFFFFFFFFFFFFFFFFFF;
  defparam u14.P = 72'b100000000000000000000000000000000000000000000000000000000000000000000001;
  defparam u15.P = 72'd1180591620717411303424;
  defparam u16.P = 72'o7;
  defparam u17.P = 72'hx5;
  defparam u18.P = 'hFFFFFFFFFFFFFFFFFF;
  defparam u19.P = 80'h5;
  defparam u20.P = 65'h5;
  defparam u21.P = 72'sh5;
  defparam u22.P = 72'h0000000000000005;
  sub u10();
  sub u11();
  sub u12();
  sub u13();
  sub u14();
  sub u15();
  sub u16();
  sub u17();
  sub u18();
  sub u19();
  sub u20();
  sub u21();
  sub u22();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
