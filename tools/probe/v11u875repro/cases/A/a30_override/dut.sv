module sub #(parameter [3:0] S = 0)(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  sub #(.S(P)) u(.a(v[3:0]), .o(o[0]));
endmodule
