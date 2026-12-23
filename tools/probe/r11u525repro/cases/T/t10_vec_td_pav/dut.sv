// § vecTdOverTypeParamNoWrap525 (residue, tools/probe/r11u525repro/README.md)
module dut(input logic [15:0] w0, w1, output logic [31:0] o);
  typedef logic [15:0] word_t;
  typedef word_t [0:0] data_t;
  data_t [1:0] arr;
  assign arr[0] = w0;
  assign arr[1] = w1;
  assign o = arr;
endmodule
