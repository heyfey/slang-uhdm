module top;
  sub m1();
  defparam top.m1.size = 5;
endmodule
module sub;
  parameter size = 1;
  logic [size-1:0] q;
endmodule
