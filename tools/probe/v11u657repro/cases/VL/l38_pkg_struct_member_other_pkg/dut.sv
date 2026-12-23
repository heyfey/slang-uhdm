package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

package use_pkg;
  typedef struct packed { logic [$bits(cfg_pkg::word_t)-1:0] body; logic tag; } frame_t;
endpackage
module dut (input logic [7:0] d, output logic [7:0] q);
  use_pkg::frame_t f;
  assign f = d;
  assign q = f;
endmodule
