package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  typedef wp::node_t loc_t;
  loc_t v;
  assign v = d;
  assign q = v;
endmodule
