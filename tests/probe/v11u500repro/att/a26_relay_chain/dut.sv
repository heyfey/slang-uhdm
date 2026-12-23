// v11u500 attack: parent passes its own type parameter into a child whose second parameter chains.
module leaf #(parameter type id_t = logic [1:0], parameter type rid_t = id_t) (output logic o);
  localparam int I = $bits(id_t);
  localparam int R = $bits(rid_t);
  assign o = '0;
endmodule
module mid #(parameter type tt = logic [4:0]) (output logic o);
  leaf #(.id_t(tt)) l (.o(o));
endmodule
module dut(output logic o1, o2);
  mid u1 (.o(o1));
  mid #(.tt(logic [8:0])) u2 (.o(o2));
endmodule
