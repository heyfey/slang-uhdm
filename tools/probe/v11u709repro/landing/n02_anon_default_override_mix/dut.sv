typedef struct packed { logic [3:0] idx; logic [7:0] start_addr; logic [1:0] tag; } my_rule_t;
module gc #(
  parameter int unsigned NoIdx = 32'd0,
  parameter type addr_t = logic,
  parameter int unsigned IW = (NoIdx > 1) ? $clog2(NoIdx) : 1,
  parameter type idx_t = logic [IW-1:0],
  parameter type rule_t = struct packed { idx_t idx; addr_t start_addr; logic [1:0] tag; }
) (input rule_t [1:0] map_i, output idx_t idx_o, output addr_t a_o, output logic [1:0] t_o);
  assign idx_o = map_i[0].idx;
  assign a_o = map_i[1].start_addr;
  assign t_o = map_i[0].tag ^ map_i[1].tag;
endmodule
module top (
  input logic [7:0] m0, input logic [75:0] m1, input logic [27:0] m2, input logic [25:0] mg [2],
  output logic i0, output logic [3:0] i1, i2, output logic [2:0] ig [2],
  output logic a0, output logic [31:0] a1, output logic [7:0] a2, output logic [7:0] ag [2],
  output logic [1:0] t0, t1, t2, output logic [1:0] tg [2]);
  gc u0 (.map_i(m0), .idx_o(i0), .a_o(a0), .t_o(t0));
  gc #(.NoIdx(10), .addr_t(logic [31:0])) u1 (.map_i(m1), .idx_o(i1), .a_o(a1), .t_o(t1));
  gc #(.rule_t(my_rule_t), .idx_t(logic [3:0]), .addr_t(logic [7:0]))
    u2 (.map_i(m2), .idx_o(i2), .a_o(a2), .t_o(t2));
  for (genvar k = 0; k < 2; k++) begin : g
    gc #(.NoIdx(8), .addr_t(logic [7:0])) u (.map_i(mg[k]), .idx_o(ig[k]), .a_o(ag[k]), .t_o(tg[k]));
  end
endmodule
