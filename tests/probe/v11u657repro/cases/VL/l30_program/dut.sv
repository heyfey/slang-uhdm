package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

program prg (input logic [6:0] d);
  logic [$bits(cfg_pkg::word_t)-1:0] v;
  initial v = d;
endprogram
module dut (input logic [6:0] d);
  prg p (.d(d));
endmodule
