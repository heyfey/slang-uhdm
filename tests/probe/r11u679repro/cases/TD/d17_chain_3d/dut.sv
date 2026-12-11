module dut #(parameter type word_t = logic [7:0])(output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0][1:0][1:0] entry_t;
  entry_t e;
endmodule
