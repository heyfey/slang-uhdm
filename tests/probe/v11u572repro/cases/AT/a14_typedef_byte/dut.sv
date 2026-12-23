// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  typedef byte my_t;
  parameter my_t P = 2'b11;
  assign o = 1'b0;
endmodule
