// pass 564 grid A a31_nonansi_local (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(y);
  output [3:0] y;
  logic [3:0] x;
  var type(x) t;
  assign x = 4'h3;
  assign t = x;
  assign y = t;
endmodule
