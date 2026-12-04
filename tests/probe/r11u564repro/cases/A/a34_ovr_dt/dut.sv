// pass 564 grid A a34_ovr_dt (§ typeOpDataTypeIsInner564); README: tools/probe/r11u564repro/README.md
module inner #(parameter type T = logic) (output T q);
  assign q = '0;
endmodule
module dut(output logic [5:0] q);
  inner #(.T(type(logic [5:0]))) u_in (.q(q));
endmodule
