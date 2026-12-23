module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef logic [1:0] n_t;
  typedef n_t [N-1:0] na_t;
  na_t s;
endmodule
