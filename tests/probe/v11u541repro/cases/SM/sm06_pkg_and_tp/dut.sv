package pk;
  typedef logic [1:0] k_t;
endpackage
module dut #(
    parameter type idx_t = logic [3:0],
    parameter type T = struct packed { idx_t idx; pk::k_t k; }
) (input T i, output pk::k_t o);
  assign o = i.k;
endmodule
