package cfg_pkg;
  parameter type PT = logic [6:0];
  typedef PT word_t;
endpackage
module dut (input logic [6:0] d, output logic [6:0] q);
  logic [$bits(cfg_pkg::word_t)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
