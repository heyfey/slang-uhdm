module dut #(parameter int AW = 8) (output logic [31:0] n);
  typedef logic [AW-1:0] r_t;
  logic [$bits(r_t)-1:0] v;
  assign v = '1;
  assign n = $bits(v) + $bits(r_t);
endmodule
