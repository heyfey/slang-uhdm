module dut #(
    parameter type idx_t = logic [3:0],
    parameter type T = union packed { idx_t idx; logic [3:0] raw; }
) (input T i, output idx_t o);
  assign o = i.idx;
endmodule
