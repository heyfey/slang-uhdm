// v11u500 attack: a class type parameter beside a sized one (no $bits on the class).
class cfg_c;
  int v;
endclass
module leaf #(parameter type c_t = cfg_c, parameter type d_t = logic [3:0]) (output logic o);
  localparam int D = $bits(d_t);
  c_t h;
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [11:0])) u2 (.o(o2));
endmodule
