package sp;
  typedef struct packed { logic [3:0] x; logic y; } rec_t;
  parameter int W = 5;
  localparam int LW = 3;
  typedef enum logic [1:0] { E0, E1 } e_t;
  logic [6:0] pv;
endpackage

package p2;
  typedef struct packed { logic [$bits(sp::rec_t)-1:0] f; logic g; } s_t;
endpackage
module dut (input logic [5:0] d, output logic [5:0] q);
  p2::s_t v;
  assign v = d;
  assign q = v;
endmodule
