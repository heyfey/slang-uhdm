package sp;
  typedef struct packed { logic [3:0] x; logic y; } rec_t;
  parameter int W = 5;
  localparam int LW = 3;
  typedef enum logic [1:0] { E0, E1 } e_t;
  logic [6:0] pv;
endpackage

interface bus_if;
  logic [$bits(sp::rec_t)-1:0] v;
endinterface
module dut (input logic [4:0] d, output logic [4:0] q);
  bus_if b ();
  assign b.v = d;
  assign q = b.v;
endmodule
