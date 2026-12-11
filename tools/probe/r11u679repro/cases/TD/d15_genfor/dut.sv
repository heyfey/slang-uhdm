module dut #(parameter type word_t = logic [7:0])(output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  for (genvar k = 0; k < 3; k++) begin : g
    pair_t e;
  end
endmodule
