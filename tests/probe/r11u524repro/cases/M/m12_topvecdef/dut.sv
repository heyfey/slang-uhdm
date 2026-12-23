module dut #(parameter type T = logic [5:0]) (input logic [6:0] d, output logic [5:0] q);
  typedef struct packed { logic v; T a; } s_t;
  s_t m;
  assign m = d;
  assign q = m.a;
endmodule
