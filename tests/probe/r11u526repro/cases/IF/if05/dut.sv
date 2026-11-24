// modport member, 1-D unpacked of packed 2-D: element then bit (unpacked x packed)
interface ifc; logic [1:0][3:0] d [2]; logic [3:0] y; modport r(input d, output y); endinterface
module rd(ifc.r p);
  always_comb begin
    p.y = '0;
    for (int w = 0; w < 2; w++) p.y = p.y ^ p.d[w][1];
  end
endmodule
module top(input logic [7:0] a, output logic [3:0] y);
  ifc i(); rd r(.p(i.r));
  assign i.d[0] = a; assign i.d[1] = ~a;
  assign y = i.y;
endmodule
