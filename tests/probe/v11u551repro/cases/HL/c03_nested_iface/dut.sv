// § lhsIfaceElemHpSpan551: a member of a nested interface through an array element
interface inner;
  logic [3:0] x;
endinterface
interface outer;
  inner n();
  logic [3:0] v;
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  outer f[2]();
  always_comb f[1].n.x = a;
  assign o = f[1].n.x;
endmodule
