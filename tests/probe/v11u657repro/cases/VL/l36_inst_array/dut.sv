package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module child (input logic [$bits(cfg_pkg::word_t)-1:0] a, output logic [$bits(cfg_pkg::word_t)-1:0] b);
  assign b = a;
endmodule
module dut (input logic [13:0] d, output logic [13:0] q);
  child u [1:0] (.a(d), .b(q));
endmodule
