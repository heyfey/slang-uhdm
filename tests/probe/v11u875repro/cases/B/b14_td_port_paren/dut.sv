module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input [3:0] w, output [3:0] o);
  typedef logic [3:0] t4;
  parameter t4 P = 8;
  sub u(.a((P)), .o(o[0]));
endmodule
