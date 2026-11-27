// § lhsIfaceElemHpSpan551: a generate loop index
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
endinterface
module dut(input logic [3:0] a, output logic [7:0] o);
  ifc f[2]();
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb f[i].v = a;
  end
  assign o = {f[1].v, f[0].v};
endmodule
