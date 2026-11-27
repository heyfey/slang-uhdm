// § lhsIfaceElemHpSpan551: a part select and a two-level select of the element member
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  always_comb begin
    f[0].v[1:0] = a[1:0];
    f[0].v[3:2] = a[3:2];
    f[1].w[1][2] = a[0];
  end
  assign o = f[0].v;
endmodule
