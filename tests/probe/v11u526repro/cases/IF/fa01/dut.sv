// modport member read with constant indices and a parameter index
interface ifc; logic [3:0] d [2][3]; logic [3:0] y; modport r(input d, output y); endinterface
module rd #(parameter int P = 1) (ifc.r p);
  assign p.y = p.d[1][2] ^ p.d[P][0] ^ p.d[0][P+1];
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  ifc i(); rd #(.P(1)) r(.p(i.r));
  for (genvar g = 0; g < 2; g++) for (genvar h = 0; h < 3; h++) begin : gg
    assign i.d[g][h] = a + 4'(g) + 4'(h);
  end
  assign y = i.y;
endmodule
