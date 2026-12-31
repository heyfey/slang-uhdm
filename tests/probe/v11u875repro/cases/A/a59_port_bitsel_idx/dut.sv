module sub(input a, output o);
  assign o = a;
endmodule

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  sub u(.a(v[P]), .o(o[0]));
endmodule
