// § lhsIfaceElemHpSpan551: an interface-array element's member written in always_comb
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  always_comb f[0].v = a;
  assign o = f[0].v;
endmodule
