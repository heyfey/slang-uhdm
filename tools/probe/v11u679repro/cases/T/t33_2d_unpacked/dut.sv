module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef logic [3:0] n_t;
  typedef n_t [1:0][1:0] b22_t;
  b22_t s [1:0];
endmodule
