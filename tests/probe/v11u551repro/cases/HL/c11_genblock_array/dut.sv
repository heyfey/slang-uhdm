// § lhsIfaceElemHpSpan551: an interface array declared and written inside a generate block
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  if (1) begin : g
    ifc f[2]();
    always_comb f[1].v = a;
  end
  assign o = g.f[1].v;
endmodule
