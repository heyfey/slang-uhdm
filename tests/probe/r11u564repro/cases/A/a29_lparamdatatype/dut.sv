// pass 564 grid A a29_lparamdatatype (§ typeOpDataTypeIsInner564); README: tools/probe/r11u564repro/README.md
module dut(output logic [3:0] y);
  localparam type T = type(logic [3:0]);
  T t;
  assign t = 4'h3;
  assign y = t;
endmodule
