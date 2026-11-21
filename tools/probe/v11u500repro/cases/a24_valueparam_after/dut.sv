// v11u500 attack: value parameter in the port list defaulting to $bits of an earlier type parameter.
module leaf #(parameter type d_t = logic [3:0], parameter int W = $bits(d_t), parameter int W2 = W + $bits(d_t)) (output logic o);
  assign o = '0;
endmodule
module dut(output logic o1, o2, o3, o4);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [8:0])) u2 (.o(o2));
  leaf #(.W(3)) u3 (.o(o3));
  leaf #(logic [1:0], 7) u4 (.o(o4));
endmodule
