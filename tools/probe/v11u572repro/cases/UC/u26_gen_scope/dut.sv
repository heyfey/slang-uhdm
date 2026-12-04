// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  if (1) begin : g
    assign out = $unsigned({8'ha4});
  end
endmodule
