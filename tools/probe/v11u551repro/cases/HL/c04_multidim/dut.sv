// § lhsIfaceElemHpSpan551: a two-dimensional interface array
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2][2]();
  always_comb begin
    f[1][0].v = a;
    f[0][1].w[0] = a;
  end
  assign o = f[1][0].v;
endmodule
