package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module child (input logic [3:0] i);
  assign dut.v = i;
endmodule
module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t v;
  child u (.i(d));
  assign q = v;
endmodule
