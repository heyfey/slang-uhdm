// § vecTdOverTypeParamNoWrap525 (residue, tools/probe/r11u525repro/README.md)
module dut(input logic [15:0] w0, output logic [31:0] o);
  typedef logic [7:0] word_t;
  typedef word_t [1:0] pair_t;
  pair_t [1:0][0:0] we;
  assign we[0][0] = w0;
  assign we[1][0] = ~w0;
  assign o = we;
endmodule
