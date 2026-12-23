// § genProcTrailSelName551 + § lhsIfaceElemHpSpan551: an interface-array element member bit in a generate process
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  for (genvar i = 0; i < 4; i++) begin : g
    always_comb f[0].v[i] = a[i];
  end
  assign o = f[0].v;
endmodule
