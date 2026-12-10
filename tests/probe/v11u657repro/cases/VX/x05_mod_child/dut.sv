package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module sub (input logic [3:0] i);
  wp::node_t v;
  assign v = i;
endmodule
module dut (input logic [3:0] d, output logic [3:0] q);
  sub u (.i(d));
  assign q = d;
endmodule
