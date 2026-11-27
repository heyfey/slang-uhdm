// § lhsIfaceElemHpSpan551: control: an unpacked struct array element's member
module dut(input logic [3:0] a, output logic [3:0] o);
  typedef struct packed { logic [3:0] v; } s_t;
  s_t s [2];
  always_comb s[0].v = a;
  assign o = s[0].v;
endmodule
