// pass 564 grid A a15_paramtype_default (§ typeOpDataTypeIsInner564); README: tools/probe/r11u564repro/README.md
module dut #(parameter type T = type(logic [3:0])) (output logic [3:0] y);
  T t;
  assign t = 4'h3;
  assign y = t;
endmodule
