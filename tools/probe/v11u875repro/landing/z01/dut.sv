// landing 875 z01: a ranged parameter read as a bit-select's index and as a bare port actual
module leaf (input [2:0] a, output o);
  assign o = ^a;
endmodule
module top (input [7:0] v, output o1, output o2, output o3);
  parameter [2:0] P = 3'd5;
  parameter [2:0] Q = 3'd2;
  parameter [2:0] K = 3'd1;
  assign o1 = v[P];
  leaf u (.a(Q), .o(o2));
  assign o3 = v[K +: 2] == 2'b01;
endmodule
