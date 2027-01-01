module top(input logic a, output logic [3:0] o1, output logic o2, output logic o3);
  sub u(.a(a));
  assign o1 = u.v[3:0];
  assign o2 = u.v[3];
  assign o3 = u.m[1][2];
endmodule
