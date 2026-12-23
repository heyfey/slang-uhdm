// pass 564 grid A a04_intvar (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(output int y);
  int x;
  var type(x) t;
  assign x = 5;
  assign t = x;
  assign y = t;
endmodule
