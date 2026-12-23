module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef logic [3:0] n_t;
  typedef n_t [1:0] b_t;
  typedef b_t [2:0] c_t;
  c_t s;
endmodule
