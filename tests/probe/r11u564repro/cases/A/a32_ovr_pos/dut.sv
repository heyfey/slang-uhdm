// pass 564 grid A a32_ovr_pos (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(type(d)) u_in (.d(d), .q(q));
endmodule
