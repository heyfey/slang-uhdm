package pk;
  typedef struct packed { logic [2:0] idx; logic s; } ov_t;
  typedef struct packed { struct packed { logic [2:0] a; logic b; } in; logic v; } ovn_t;
  typedef union packed { logic [2:0] idx; logic [2:0] raw; } ovu_t;
  typedef struct packed { logic [2:0] W_m; logic [2:0] idx_t_m; } ovw_t;
endpackage
module gc #(parameter int unsigned W = 2, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output logic o);
  assign o = map_i[0].idx[0];
endmodule
module dut (input logic [7:0] m, output logic o, p, q);
  gc #(.rule_t(pk::ov_t)) u (.map_i(m), .o);
  gc #(.rule_t(pk::ov_t), .W(3)) v (.map_i(m), .o(p));
  gc #(.W(1), .rule_t(pk::ov_t)) w (.map_i(m), .o(q));
endmodule
