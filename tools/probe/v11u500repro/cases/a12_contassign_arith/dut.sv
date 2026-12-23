// v11u500 attack: $bits(T) in continuous assignments with arithmetic.
module leaf #(parameter type d_t = logic [4:0]) (output int o, output int p);
  localparam int D = $bits(d_t) + 3;
  assign o = $bits(d_t) * 2;
  assign p = D;
endmodule
module dut(output int o1, p1, o2, p2);
  leaf u1 (.o(o1), .p(p1));
  leaf #(.d_t(logic [9:0])) u2 (.o(o2), .p(p2));
endmodule
