// § lhsIfaceElemHpSpan551: control: an interface-array element read on the right side
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f[2]();
  assign f[0].v = a;
  assign f[0].w = '0;
  always_comb begin
    o = f[0].v;
    q = f[0].w[1];
  end
endmodule
