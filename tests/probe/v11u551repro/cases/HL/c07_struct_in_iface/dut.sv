// § lhsIfaceElemHpSpan551: a struct member of an interface-array element
interface ifc;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  s_t s;
endinterface
module dut(input logic [1:0] a, output logic [3:0] o);
  ifc f[2]();
  always_comb f[0].s.a = a;
  always_comb f[0].s.b = a;
  assign o = f[0].s;
endmodule
