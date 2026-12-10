
module dut;
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  for (genvar g = 0; g < 3; g++) begin : gf u_t evt [3]; end
endmodule
