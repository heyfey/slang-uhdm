module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output o);
  typedef logic [3:0] t4;
  parameter t4 P = 8;
  sub u(.a(P), .o(o));
endmodule
