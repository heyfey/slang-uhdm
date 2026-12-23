// pass 564 grid A a33_ovr_named_samename: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module inner #(parameter type T = logic) (input logic [1:0] e, output T q);
  logic [2:0] e2;
  assign q = '0;
endmodule
module dut(input logic [1:0] e, output logic [5:0] q);
  logic [5:0] e2;
  inner #(.T(type(e2))) u_in (.e(e), .q(q));
endmodule
