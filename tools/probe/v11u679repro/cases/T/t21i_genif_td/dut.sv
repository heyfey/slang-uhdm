module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  if (N == 2) begin : gi
    typedef T [1:0] gt_t;
    gt_t s;
  end
endmodule
