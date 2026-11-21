// v11u500 attack: a string type parameter beside a sized one.
module leaf #(parameter type s_t = string, parameter type d_t = logic [3:0]) (output logic o);
  localparam int D = $bits(d_t);
  s_t name;
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [11:0])) u2 (.o(o2));
endmodule
