// pass 564 grid A a01_portvar (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [5:0] y);
  var type(a) t;
  assign t = a;
  assign y = t;
endmodule
