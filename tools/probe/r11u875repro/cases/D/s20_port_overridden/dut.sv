module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module mid #(parameter [3:0] P = 8)(input [10:0] v, input w, output o);
  sub u(.a(P), .o(o));
endmodule

module top(input [10:0] v, input w, output o);
  mid #(.P(5)) m(.v(v), .w(w), .o(o));
endmodule
