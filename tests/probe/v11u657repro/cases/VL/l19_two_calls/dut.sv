package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [13:0] d, output logic [13:0] q);
  logic [$bits(cfg_pkg::word_t)+$bits(cfg_pkg::word_t)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
