// r11u500 TB: child's parameter-port-list localparam over an OVERRIDDEN type parameter.
module child #(parameter type id_t = logic, localparam int DEPTH = (1 << $bits(id_t))) (input id_t i, output logic o);
  assign o = i;
endmodule
module dut(input logic [2:0] i, output logic o);
  child #(.id_t(logic [2:0])) u (.i(i), .o(o));
endmodule
