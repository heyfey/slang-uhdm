module sub #(parameter type word_t = logic [7:0]) (input logic [31:0] a, output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0] entry_t;
  entry_t e;
  assign e = a;
  assign o = e;
endmodule
module dut(input logic [31:0] a, output logic [31:0] o);
  sub #(.word_t(logic [7:0])) u(.a(a), .o(o));
endmodule
