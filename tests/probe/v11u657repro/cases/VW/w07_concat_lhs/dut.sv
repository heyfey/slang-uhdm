package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t v;
  logic x;
  assign {v, x} = {d, 1'b0};
  assign q = v;
endmodule
