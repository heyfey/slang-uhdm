package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
endpackage
package use_pkg;
  import cfg_pkg::*;
  typedef pair_s word_t;
endpackage
module dut (input logic [6:0] d, output logic [6:0] q);
  logic [$bits(use_pkg::word_t)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
