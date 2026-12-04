// § unsignedConcatArgKept572: in an instantiated child
module child (output logic [15:0] out);
  assign out = $unsigned({4'h5, 2'b10});
endmodule
module dut (output logic [15:0] out);
  child u (.out(out));
endmodule
