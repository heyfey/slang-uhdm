// § std2023Default833 residue: an `inside` range with `+/-` (1800-2023). The law reads it (pristine rejects it);
// golden's range object differs from ours (CMP_NOTEQUAL): an open row of the exporter, not of the language version.
module top(input logic [7:0] a, output logic o);
  assign o = a inside {[8'd10 +/- 8'd2]};
endmodule
