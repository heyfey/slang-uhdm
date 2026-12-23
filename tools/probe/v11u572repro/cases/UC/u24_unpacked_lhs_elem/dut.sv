// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [7:0] out);
  logic [7:0] m [2];
  assign m[0] = $unsigned({4'h5, 4'h3});
  assign m[1] = '0;
  assign out = m[0];
endmodule
