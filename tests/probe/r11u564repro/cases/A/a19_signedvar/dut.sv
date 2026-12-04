// pass 564 grid A a19_signedvar (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(input logic signed [3:0] s, output logic [7:0] z);
  var type(s) t;
  assign t = s;
  assign z = 8'(t);
endmodule
