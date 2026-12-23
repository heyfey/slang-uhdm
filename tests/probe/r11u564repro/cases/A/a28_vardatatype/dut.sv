// pass 564 grid A a28_vardatatype (§ typeOpDataTypeIsInner564); README: tools/probe/r11u564repro/README.md
module dut(output logic [3:0] y);
  var type(logic [3:0]) t;
  assign t = 4'h3;
  assign y = t;
endmodule
