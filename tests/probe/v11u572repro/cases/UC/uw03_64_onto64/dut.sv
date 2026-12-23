// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [63:0] out);
  assign out = $unsigned({32'hffffffff, 32'h1});
endmodule
