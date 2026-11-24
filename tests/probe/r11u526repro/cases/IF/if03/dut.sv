// modport member, 2-D unpacked, written in a loop (Lhs)
interface ifc; logic [3:0] d [2][2]; modport w(output d); endinterface
module wr(ifc.w p, input logic [3:0] a);
  always_comb for (int w = 0; w < 2; w++) for (int k = 0; k < 2; k++) p.d[w][k] = a + 4'(w) + 4'(k);
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  ifc i(); wr u(.p(i.w), .a(a));
  assign y = i.d[1][1];
endmodule
