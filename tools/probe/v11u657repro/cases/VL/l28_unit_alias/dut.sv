package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
endpackage
typedef cfg_pkg::pair_s uword_t;
module dut (input logic [6:0] d, output logic [6:0] q);
  logic [$bits(uword_t)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
