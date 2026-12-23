// pass 564 grid A a09_nonansi (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(a, y);
  input [5:0] a;
  output [5:0] y;
  var type(a) t;
  assign t = a;
  assign y = t;
endmodule
