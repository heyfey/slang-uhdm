package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module drv (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t v;
  drv u (.o(v), .i(d));
  assign q = v;
endmodule
