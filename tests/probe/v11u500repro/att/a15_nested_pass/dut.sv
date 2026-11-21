// v11u500 attack: type parameters passed through two levels of hierarchy.
module leafx #(parameter type t = logic) (output logic o);
  localparam int W = $bits(t);
  assign o = '0;
endmodule
module mid #(parameter type mt = logic [3:0]) (output logic o);
  localparam int MW = $bits(mt);
  leafx #(.t(mt)) l (.o(o));
endmodule
module dut(output logic o1, o2, o3);
  mid u1 (.o(o1));
  mid #(.mt(logic [12:0])) u2 (.o(o2));
  leafx u3 (.o(o3));
endmodule
