package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic en, input logic [3:0] d, output logic [3:0] q);
  wp::node_t v;
  always_latch if (en) v = d;
  assign q = v;
endmodule
