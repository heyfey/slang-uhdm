// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  localparam logic [31:0] P = $unsigned({8'ha4});
  assign out = P;
endmodule
