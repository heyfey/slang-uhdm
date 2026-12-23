class C #(type T = logic [3:0]);
  typedef struct packed { T a; logic b; } m_t;
  m_t r;
endclass
module dut(input logic [5:0] d, output logic [5:0] q);
  C #(logic [5:0]) c;
  assign q = d;
endmodule
