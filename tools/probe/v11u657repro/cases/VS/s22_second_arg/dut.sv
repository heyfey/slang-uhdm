package sp;
  typedef struct packed { logic [3:0] x; logic y; } rec_t;
  parameter int W = 5;
  localparam int LW = 3;
  typedef enum logic [1:0] { E0, E1 } e_t;
  logic [6:0] pv;
endpackage

package one_pkg;
  parameter int ONE = 1;
endpackage
module dut (input logic [7:0] d, output logic [7:0] q);
  logic [3:0][1:0] m;
  logic [$left(m, one_pkg::ONE):0] v;
  assign v = d;
  assign q = v;
  assign m = '0;
endmodule
