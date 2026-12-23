package pk;
  typedef struct packed { logic [2:0] idx; logic s; } ov_t;
  typedef logic [3:0] v_t;
endpackage
typedef struct packed { logic [2:0] idx; logic s; } ut_t;
module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input rule_t map_i, output logic o);
  assign o = ^map_i;
endmodule
module dut (input logic [7:0] m, output logic o, p);
  typedef struct packed { logic [2:0] idx; logic s; } lt_t;
  gc #(.rule_t(lt_t)) u (.map_i(m[3:0]), .o);

endmodule
