module gc #(parameter type a_t = logic, parameter type rule_t = struct packed { a_t idx; logic s; }) (input rule_t map_i, output logic o);
  assign o = map_i[0];
endmodule
module dut (input logic [1:0] map_i, output logic o);
  gc u (.map_i, .o);
endmodule
