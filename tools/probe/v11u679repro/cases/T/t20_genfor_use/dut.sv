module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [1:0] t2_t;
  for (genvar g = 0; g < 3; g++) begin : gl
    t2_t s;
  end
endmodule
