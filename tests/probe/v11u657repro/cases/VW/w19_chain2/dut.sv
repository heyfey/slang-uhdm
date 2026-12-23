package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
  typedef node_t node2_t;
endpackage
module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node2_t v;
  assign v = d;
  assign q = v;
endmodule
