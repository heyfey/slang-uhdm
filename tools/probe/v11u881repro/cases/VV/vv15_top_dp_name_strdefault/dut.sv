module sub;
  parameter P = "";
endmodule

module top;
  parameter C = 10;
  defparam s.P = C;
  sub s();
endmodule
