module dut #(parameter type word_t = logic [7:0]) (input logic [15:0] a, output logic [15:0] o);
  typedef word_t [1:0] pair_t;
  pair_t p;
  assign p = a;
  assign o = p;
endmodule
