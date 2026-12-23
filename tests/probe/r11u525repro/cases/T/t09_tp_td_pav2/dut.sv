// § vecTdOverTypeParamNoWrap525 (residue, tools/probe/r11u525repro/README.md)
module dut #(parameter type word_t = logic [7:0]) (input logic [15:0] w0, output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  pair_t [1:0][0:0] we;
  assign we[0][0] = w0;
  assign we[1][0] = ~w0;
  assign o = we;
endmodule
