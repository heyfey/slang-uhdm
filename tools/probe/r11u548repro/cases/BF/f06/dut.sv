module dut #(parameter int AW = 8) (output logic [31:0] n);
  typedef logic [AW-1:0] r_t;
  logic [$bits(r_t)-1:0] w;
  assign w = '1;
  assign n = $bits(w);
endmodule
