package cfg_pkg;
  typedef logic [1:0] arr_t [3];
  typedef arr_t word_t;
endpackage
module dut (input logic [5:0] d, output logic [5:0] q);
  logic [$bits(cfg_pkg::word_t)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
