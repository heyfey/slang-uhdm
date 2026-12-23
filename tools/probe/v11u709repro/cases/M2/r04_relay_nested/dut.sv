module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { struct packed { idx_t a; logic b; } in; logic v; }) (input rule_t [1:0] map_i, output logic o);
  assign o = map_i[0].in.a[0];
endmodule
module ch #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { struct packed { idx_t a; logic b; } in; logic v; }) (input rule_t [1:0] map_i, output logic o);
  gc #(.rule_t(rule_t)) u (.map_i, .o);
endmodule
module dut (input logic [7:0] m, output logic o);
  ch u (.map_i(m), .o);
endmodule
