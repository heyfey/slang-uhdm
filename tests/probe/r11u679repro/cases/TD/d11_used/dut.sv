module dut #(parameter type word_t = logic [7:0])(output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  pair_t e;
  always_comb e = '0;
  assign o = e;
endmodule
