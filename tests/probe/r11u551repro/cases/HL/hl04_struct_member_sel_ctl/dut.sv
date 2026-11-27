// § lhsIfaceElemHpSpan551: control: a struct member's element
module dut(input logic [3:0] a, output logic [7:0] o);
  typedef struct packed { logic [1:0][3:0] w; } s_t;
  s_t s;
  always_comb begin s.w[0] = a; s.w[1] = a; end
  assign o = s;
endmodule
