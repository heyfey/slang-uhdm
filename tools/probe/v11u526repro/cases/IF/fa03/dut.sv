// 3-D member, all three indices variable, through a modport
interface ifc; logic d [2][2][2]; logic y; modport r(input d, output y); endinterface
module rd(ifc.r p);
  always_comb begin
    p.y = 1'b0;
    for (int a = 0; a < 2; a++) for (int b = 0; b < 2; b++) for (int c = 0; c < 2; c++)
      p.y = p.y ^ p.d[a][b][c];
  end
endmodule
module top(input logic [7:0] a, output logic y);
  ifc i(); rd r(.p(i.r));
  for (genvar g = 0; g < 8; g++) begin : gg
    assign i.d[g/4][(g/2)%2][g%2] = a[g];
  end
  assign y = i.y;
endmodule
