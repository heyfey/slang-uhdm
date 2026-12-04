// pass 564 grid A a17_twoinst (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module sub(input logic [5:0] a, output logic [5:0] y);
  var type(a) t;
  assign t = a;
  assign y = t;
endmodule
module dut(input logic [5:0] a, output logic [5:0] y1, y2);
  sub u1(.a(a), .y(y1));
  sub u2(.a(a), .y(y2));
endmodule
