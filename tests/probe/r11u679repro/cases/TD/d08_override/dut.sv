module sub #(parameter type word_t = logic [7:0])(output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  pair_t e;
  assign o = e;
endmodule
module dut(output logic [31:0] o1, o2);
  sub #(.word_t(logic [3:0])) s1(o1);
  sub s2(o2);
endmodule
