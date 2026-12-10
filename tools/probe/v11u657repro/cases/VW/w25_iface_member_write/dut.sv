package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

interface bus_if;
  wp::node_t v;
endinterface
module dut (input logic [3:0] d, output logic [3:0] q);
  bus_if b ();
  assign b.v = d;
  assign q = b.v;
endmodule
