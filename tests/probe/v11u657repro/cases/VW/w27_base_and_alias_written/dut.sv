package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::cell_t a;
  wp::node_t b;
  assign a = d;
  assign b = d;
  assign q = a ^ b;
endmodule
