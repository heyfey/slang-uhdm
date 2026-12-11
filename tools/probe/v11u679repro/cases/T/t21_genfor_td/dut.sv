module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  for (genvar g = 0; g < 3; g++) begin : gl
    typedef T [1:0] gt_t;
    gt_t s;
  end
endmodule
