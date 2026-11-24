// § defVarKwNoNetType525 (residue, tools/probe/r11u525repro/README.md)
module dut(input logic [3:0] a, output logic [3:0] y);
  var reg [3:0] v;
  always_comb v = a;
  assign y = v;
endmodule
