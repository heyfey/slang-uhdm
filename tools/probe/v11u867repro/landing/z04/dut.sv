module sub (output [15:0] o, output z);
  parameter [15:0] P = 16'h0;
  parameter Q = 1'b0;
  parameter R = "r0";
  assign o = P;
  assign z = Q;
endmodule
module top (output [15:0] o1, o2, output z1, z2);
  sub #(.P("xy"), .Q("k")) u1 (.o(o1), .z(z1));
  sub #(.R("longer")) u2 (.o(o2), .z(z2));
  defparam u2.Q = "m";
endmodule
