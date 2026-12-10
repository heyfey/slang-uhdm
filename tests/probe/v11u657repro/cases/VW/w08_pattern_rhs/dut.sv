package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t v;
  assign v = '{f: d[3:1], g: d[0]};
  assign q = v;
endmodule
