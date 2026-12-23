// v11u572 § unsignedConcatArgKept572: attack case
module child (output logic [15:0] out);
  assign out = $unsigned({4'h5, 2'b10});
endmodule
module dut (output logic [15:0] o1, o2);
  child u1 (.out(o1));
  child u2 (.out(o2));
endmodule
