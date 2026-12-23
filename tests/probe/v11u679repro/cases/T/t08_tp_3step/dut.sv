module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [1:0] t2_t;
  typedef t2_t [1:0] t3_t;
  typedef t3_t [1:0] t4_t;
  t4_t s;
endmodule
