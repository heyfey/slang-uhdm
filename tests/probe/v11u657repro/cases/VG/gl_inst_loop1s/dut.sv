package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module child (input logic [6:0] a, output logic [6:0] b);
  logic [$bits(cfg_pkg::word_t)-4'd1:0] v;
  assign v = a;
  assign b = v;
endmodule
module dut (input logic [6:0] d, output logic [6:0] q);
  for (genvar k = 0; k < 1; k++) begin : lp
    child u (.a(d), .b());
  end
  assign q = d;
endmodule
