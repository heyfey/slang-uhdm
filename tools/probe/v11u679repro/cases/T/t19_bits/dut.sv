module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [1:0] t2_t;
  int s;
  assign s = $bits(t2_t);
endmodule
