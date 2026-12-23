module top #(parameter type word_t = logic [7:0]) (input logic [7:0] a, output logic [15:0] o);
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0] entry_t;
  pair_t e;
  assign e = {2{a}};
  assign o = e;
endmodule
