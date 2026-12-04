// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  localparam logic [7:0] P = 8'ha4;
  assign out = $unsigned({&P, |P});
endmodule
