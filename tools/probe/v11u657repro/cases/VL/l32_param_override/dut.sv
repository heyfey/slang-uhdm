package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module child #(parameter int W = 1) (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module dut (input logic [6:0] d, output logic [6:0] q);
  child #(.W($bits(cfg_pkg::word_t))) u (.a(d), .b(q));
endmodule
