package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (inout wire [$bits(cfg_pkg::word_t)-1:0] io, input logic [6:0] d, input logic en);
  assign io = en ? d : 'z;
endmodule
