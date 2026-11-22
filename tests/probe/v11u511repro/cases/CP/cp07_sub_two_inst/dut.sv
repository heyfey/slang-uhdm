module sub;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic y;
  assign y = x matches tagged a 4'd3 ? 1'b1 : 1'b0;
endmodule
module top;
  sub s1();
  sub s2();
endmodule
