module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module mid(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  sub u(.a(P), .o(o));
endmodule

module top(input [10:0] v, input w, output o1, output o2);
  mid m1(.v(v), .w(w), .o(o1));
  mid m2(.v(v), .w(w), .o(o2));
endmodule
