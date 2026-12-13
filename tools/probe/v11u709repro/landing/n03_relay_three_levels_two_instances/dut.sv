module gc #(
  parameter int unsigned NoIdx = 32'd0,
  parameter type addr_t = logic,
  parameter int unsigned IW = (NoIdx > 1) ? $clog2(NoIdx) : 1,
  parameter type idx_t = logic [IW-1:0],
  parameter type rule_t = struct packed { idx_t idx; addr_t start_addr; }
) (input rule_t [1:0] map_i, output idx_t idx_o, output rule_t first_o);
  assign idx_o = map_i[0].idx;
  assign first_o = map_i[0];
endmodule
module mid #(
  parameter int unsigned NoIdx = 32'd0,
  parameter type addr_t = logic,
  parameter int unsigned IW = (NoIdx > 1) ? $clog2(NoIdx) : 1,
  parameter type idx_t = logic [IW-1:0],
  parameter type rule_t = struct packed { idx_t idx; addr_t start_addr; }
) (input rule_t [1:0] map_i, output idx_t idx_a, idx_b, output rule_t fa, fb);
  gc #(.addr_t(addr_t), .rule_t(rule_t), .idx_t(idx_t)) ua (.map_i(map_i), .idx_o(idx_a), .first_o(fa));
  gc #(.addr_t(addr_t), .rule_t(rule_t), .idx_t(idx_t)) ub (.map_i(map_i), .idx_o(idx_b), .first_o(fb));
endmodule
module outer #(
  parameter int unsigned NoIdx = 32'd0,
  parameter type addr_t = logic,
  parameter int unsigned IW = (NoIdx > 1) ? $clog2(NoIdx) : 1,
  parameter type idx_t = logic [IW-1:0],
  parameter type rule_t = struct packed { idx_t idx; addr_t start_addr; }
) (input rule_t [1:0] map_i, output idx_t idx_a, idx_b, output rule_t fa, fb);
  mid #(.NoIdx(NoIdx), .addr_t(addr_t), .rule_t(rule_t), .idx_t(idx_t))
    um (.map_i(map_i), .idx_a(idx_a), .idx_b(idx_b), .fa(fa), .fb(fb));
endmodule
module top (input logic [71:0] m, output logic [3:0] ia, ib, output logic [35:0] fa, fb);
  outer #(.NoIdx(10), .addr_t(logic [31:0])) u (.map_i(m), .idx_a(ia), .idx_b(ib), .fa(fa), .fb(fb));
endmodule
