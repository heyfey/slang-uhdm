// pass 564 grid A a02_localvar (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(output logic [3:0] y);
  logic [3:0] x;
  var type(x) t;
  assign x = 4'h5;
  assign t = x;
  assign y = t;
endmodule
