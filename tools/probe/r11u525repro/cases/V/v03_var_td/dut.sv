// § defVarKwNoNetType525 (residue, tools/probe/r11u525repro/README.md)
module dut(input logic [3:0] a, output logic [3:0] y);
  typedef logic [3:0] w_t;
  var w_t v;
  always_comb v = a ^ 4'h5;
  assign y = v;
endmodule
