module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [N-1:0] tn_t;
  tn_t s;
endmodule
