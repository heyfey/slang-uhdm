module sub(input [3:0] a, output [3:0] o);
  assign o = a;
endmodule

module top(input [10:0] v, input w, output [10:0] o);
  parameter [3:0] P = 8;
  sub u(.a(v[3:0]), .o(o[P]));
endmodule
