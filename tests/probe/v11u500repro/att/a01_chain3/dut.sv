// v11u500 attack: three-level chained type-parameter defaults.
module leaf #(parameter type a_t = logic [2:0], parameter type b_t = a_t, parameter type c_t = b_t) (output logic o);
  localparam int WA = $bits(a_t);
  localparam int WC = $bits(c_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2, o3, o4);
  leaf u1 (.o(o1));
  leaf #(.a_t(logic [5:0])) u2 (.o(o2));
  leaf #(.b_t(logic [7:0])) u3 (.o(o3));
  leaf #(.c_t(logic [8:0])) u4 (.o(o4));
endmodule
