package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output int q);
  always_comb q = $bits(cfg_pkg::word_t) - 1;
endmodule
