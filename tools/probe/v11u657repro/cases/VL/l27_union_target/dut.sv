package cfg_pkg;
  typedef union packed { logic [6:0] raw; logic [6:0] cooked; } pair_u;
  typedef pair_u word_t;
endpackage
module dut (input logic [6:0] d, output logic [6:0] q);
  logic [$bits(cfg_pkg::word_t)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
