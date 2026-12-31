module sub2(input [3:0] a, input [3:0] b, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  parameter [3:0] R = 3;
  sub2 u(.a(P), .b(R), .o(o[0]));
endmodule
