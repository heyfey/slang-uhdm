package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  enum logic [$bits(cfg_pkg::word_t)-1:0] {ST_A, ST_B} st;
  assign st = ST_A;
  assign q = st;
endmodule
