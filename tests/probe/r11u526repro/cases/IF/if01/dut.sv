// modport member, 2-D unpacked, loop-variable indices (the target shape)
interface ifc; logic [3:0] d [2][2]; logic [3:0] y; modport r(input d, output y); endinterface
module rd(ifc.r p);
  always_comb begin
    p.y = '0;
    for (int w = 0; w < 2; w++) for (int k = 0; k < 2; k++) p.y = p.y ^ p.d[w][k];
  end
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  ifc i(); rd r(.p(i.r));
  assign i.d[0][0] = a; assign i.d[0][1] = ~a; assign i.d[1][0] = a; assign i.d[1][1] = 4'h3;
  assign y = i.y;
endmodule
