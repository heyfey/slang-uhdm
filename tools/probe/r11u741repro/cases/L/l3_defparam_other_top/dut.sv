module top;
  sub m1();
endmodule
module sub;
  parameter size = 1;
  logic [size-1:0] q;
endmodule
module annotate;
  defparam top.m1.size = 5;
endmodule
