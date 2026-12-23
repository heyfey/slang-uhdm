// v11u500 attack: default that is a struct over another type parameter.
module leaf #(parameter type a_t = logic [2:0], parameter type s_t = struct packed { a_t x; logic y; }) (output logic o);
  localparam int S = $bits(s_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.a_t(logic [6:0])) u2 (.o(o2));
endmodule
