package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  logic [$bits(cfg_pkg::word_t) > 4 ? 6 : 3:0] v;
  assign v = d;
  assign q = v;
endmodule
