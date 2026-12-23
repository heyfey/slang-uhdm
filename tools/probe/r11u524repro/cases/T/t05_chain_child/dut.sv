module m #(parameter type word_t = logic [7:0]) (input logic [7:0] a, output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0] entry_t;
  entry_t e;
  assign e = {4{a}};
  assign o = e;
endmodule
module top(input logic [7:0] a, output logic [31:0] o);
  m u (.a(a), .o(o));
endmodule
