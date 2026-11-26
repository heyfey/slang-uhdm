// rank 33: the member is a bare type parameter (no packed dims).
module dut #(
    parameter type idx_t = logic [3:0],
    parameter type rule_t = struct packed { idx_t idx; logic [7:0] a; }
) (input rule_t r, output idx_t o);
  assign o = r.idx;
endmodule
