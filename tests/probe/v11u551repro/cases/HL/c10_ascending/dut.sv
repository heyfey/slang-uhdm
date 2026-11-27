// § lhsIfaceElemHpSpan551: an ascending range interface array and a long name
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc register_if[1:2]();
  always_comb register_if[2].v = a;
  assign o = register_if[2].v;
endmodule
