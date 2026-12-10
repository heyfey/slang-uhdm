package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut #(parameter logic [$bits(cfg_pkg::word_t)-1:0] PV = 7'h5) (input logic [6:0] d, output logic [6:0] q);
  assign q = d ^ PV;
endmodule
