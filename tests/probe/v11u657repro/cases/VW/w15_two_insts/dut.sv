package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module child (input logic [3:0] i, output logic [3:0] o);
  wp::node_t v;
  assign v = i;
  assign o = v;
endmodule
module dut (input logic [3:0] d, output logic [3:0] q, output logic [3:0] r);
  child u1 (.i(d), .o(q));
  child u2 (.i(d), .o(r));
endmodule
