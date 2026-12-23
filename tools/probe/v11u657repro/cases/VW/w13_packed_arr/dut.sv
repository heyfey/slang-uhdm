package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t [1:0] pa;
  assign pa = {d, d};
  assign q = pa[1];
endmodule
