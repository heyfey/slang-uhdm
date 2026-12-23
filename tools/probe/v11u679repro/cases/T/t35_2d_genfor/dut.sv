module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef logic [3:0] n_t;
  typedef n_t [1:0][1:0] b22_t;
  for (genvar g = 0; g < 3; g++) begin : gl
    b22_t s;
  end
endmodule
